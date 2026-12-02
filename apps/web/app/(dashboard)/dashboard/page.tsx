import type { Metadata } from 'next';
import { ActionPlan } from '../../../components/dashboard/action-plan';
import { BiomarkersCard } from '../../../components/dashboard/biomarkers-card';
import { HealthAreas } from '../../../components/dashboard/health-areas';
import { Insights } from '../../../components/dashboard/insights';
import { ScoreCard } from '../../../components/dashboard/score-card';
import { TestingCard } from '../../../components/dashboard/testing-card';
import { WelcomeCard } from '../../../components/dashboard/welcome-card';
import { dashboardPages } from '../../../content/dashboard-nav';
import { formatMonth } from '../../../lib/health/format';
import { getHomeSummary } from '../../../lib/member-data';

export const metadata: Metadata = {
  title: dashboardPages.summary.label,
};

export default async function DashboardHomePage() {
  const summary = await getHomeSummary();
  const [latestDraw, previousDraw] = summary.draws;
  if (!latestDraw) throw new Error('Home needs at least one draw.');
  // changes are described as "since April", after the previous draw
  const since = previousDraw ? formatMonth(previousDraw.drawn) : undefined;

  return (
    <div className="flex flex-col gap-7 lg:gap-10">
      <WelcomeCard
        firstName={summary.firstName}
        latestDraw={latestDraw}
        clinician={summary.clinician}
      />
      {/* one-off: 90rem is where three columns stop squeezing the score and testing rows; below it testing runs full width */}
      <div className="grid gap-7 md:grid-cols-2 md:gap-5 min-[90rem]:grid-cols-3">
        <ScoreCard score={summary.score} drawn={latestDraw.drawn} since={since} />
        <BiomarkersCard biomarkers={summary.biomarkers} drawn={latestDraw.drawn} since={since} />
        <TestingCard
          draws={summary.draws}
          nextDrawDue={summary.nextDrawDue}
          resultsConsultBooked={summary.resultsConsultBooked}
          clinician={summary.clinician}
          className="md:col-span-2 min-[90rem]:col-span-1"
        />
      </div>
      <HealthAreas areas={summary.areas} since={since} />
      <Insights insights={summary.insights} />
      <ActionPlan plan={summary.plan} focus={summary.focus} />
    </div>
  );
}
