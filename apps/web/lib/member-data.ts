// The one place dashboard pages get member data from. It reads the demo member from the
// database and works out what the screens show. When sign-in exists, the member id comes from
// the session instead of DEMO_MEMBER_ID.

import { demoInsights, type Insight } from '../content/demo/insights';
import { demoMemberId } from './config';
import { type AreaId, areaLabel } from './health/areas';
import { planCategoryLabel, type Recommendation } from './health/plan';
import { improvedCount, resultsOn, statusCounts } from './health/results';
import { type Contribution, scoreResults } from './health/scores';
import type { Direction, Draw, Status } from './health/types';
import { readHome, readMember, type WeeklyFocus } from './member-database';

export type Member = {
  firstName: string;
  fullName: string;
  initials: string;
  unreadNotifications: number;
};

export async function getMember(): Promise<Member> {
  const { firstName, lastName, unreadNotifications } = await readMember(demoMemberId());
  return {
    firstName,
    fullName: `${firstName} ${lastName}`,
    initials: `${firstName.charAt(0)}${lastName.charAt(0)}`,
    unreadNotifications,
  };
}

export type AreaSummary = {
  id: AreaId;
  label: string;
  // rounded for display; areas are ranked on the unrounded scores
  score: number;
  previousScore?: number;
  status: Status;
  drivers: string[];
};

// one line of the "How this is calculated" panel
export type ScoreFactor = { name: string; status: Status; direction?: Direction; points: number };

export type PlanItem = Recommendation & { categoryLabel: string; areaLabels: string[] };

export type HomeSummary = {
  firstName: string;
  clinician: string;
  // newest first
  draws: Draw[];
  nextDrawDue: string;
  resultsConsultBooked: boolean;
  score: {
    value: number;
    previous?: number;
    areaCount: number;
    // most negative first
    holdingBack: ScoreFactor[];
    // most positive first
    helping: ScoreFactor[];
  };
  // the latest draw's results; improved compares each with the draw before
  biomarkers: { total: number; counts: Record<Status, number>; improved: number };
  // where focus will help most first
  areas: AreaSummary[];
  focus: WeeklyFocus & { categoryLabel: string; areaLabels: string[] };
  insights: Insight[];
  // by rank
  plan: PlanItem[];
};

function toFactor({ result, points }: Contribution): ScoreFactor {
  const { status, direction } = result.observation.interpretation;
  return { name: result.biomarker.name, status, direction, points };
}

function toPlanItem(recommendation: Recommendation): PlanItem {
  return {
    ...recommendation,
    categoryLabel: planCategoryLabel(recommendation.category),
    areaLabels: recommendation.areas.map(areaLabel),
  };
}

export async function getHomeSummary(): Promise<HomeSummary> {
  const home = await readHome(demoMemberId());
  const { draws, series, recommendations, weeklyFocus } = home;
  const [previousDraw, latestDraw] = draws.slice(-2);
  if (!latestDraw) throw new Error('The member has no draws.');

  const latestResults = resultsOn(series, latestDraw.drawn);
  const current = scoreResults(latestResults);
  const previous = previousDraw ? scoreResults(resultsOn(series, previousDraw.drawn)) : undefined;
  const previousArea = (id: AreaId) => previous?.areas.find((area) => area.area === id)?.score;
  const round = (score: number | undefined) =>
    score === undefined ? undefined : Math.round(score);

  const areas = [...current.areas]
    .sort((a, b) => a.score - b.score)
    .map(
      (area): AreaSummary => ({
        id: area.area,
        label: areaLabel(area.area),
        score: Math.round(area.score),
        previousScore: round(previousArea(area.area)),
        status: area.status,
        drivers: area.drivers.map((driver) => driver.biomarker.shortName),
      }),
    );

  const factors = current.contributions.map(toFactor);
  const focusRecommendation = recommendations.find(
    (entry) => entry.id === weeklyFocus.recommendationId,
  );
  if (!focusRecommendation) throw new Error('The weekly focus points at a missing recommendation.');

  return {
    firstName: home.firstName,
    clinician: home.clinician,
    draws: [...draws].reverse(),
    nextDrawDue: home.nextDrawDue,
    resultsConsultBooked: home.resultsConsultBooked,
    score: {
      value: Math.round(current.score),
      previous: round(previous?.score),
      areaCount: current.areas.length,
      holdingBack: factors.filter((f) => f.points < 0).sort((a, b) => a.points - b.points),
      helping: factors.filter((f) => f.points > 0).sort((a, b) => b.points - a.points),
    },
    biomarkers: {
      total: latestResults.length,
      counts: statusCounts(latestResults),
      improved: improvedCount(series),
    },
    areas,
    focus: {
      ...weeklyFocus,
      categoryLabel: planCategoryLabel(focusRecommendation.category),
      areaLabels: weeklyFocus.areas.map(areaLabel),
    },
    insights: demoInsights,
    plan: [...recommendations].sort((a, b) => a.rank - b.rank).map(toPlanItem),
  };
}
