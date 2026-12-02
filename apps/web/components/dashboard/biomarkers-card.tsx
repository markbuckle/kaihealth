import { home } from '../../content/dashboard';
import { dashboardPages } from '../../content/dashboard-nav';
import { cn } from '../../lib/cn';
import { formatShortMonthYear } from '../../lib/health/format';
import type { HomeSummary } from '../../lib/member-data';
import { Card } from '../ui/card';
import { Eyebrow } from '../ui/eyebrow';
import { StatusChart } from '../ui/status-chart';
import { PageLink, SoonLabel, textLinkClassName } from './page-link';

const copy = home.biomarkers;
const { results } = dashboardPages;

// The latest draw at a glance: how many biomarkers were tested, how many have each status,
// and how many moved to a better status since the draw before.
export function BiomarkersCard({
  biomarkers,
  drawn,
  since,
}: {
  biomarkers: HomeSummary['biomarkers'];
  drawn: string;
  since: string | undefined;
}) {
  return (
    <Card
      as="article"
      variant="lit"
      aria-labelledby="biomarkers-title"
      className="flex flex-col gap-4 p-5 md:p-6"
    >
      <div className="flex items-baseline justify-between gap-3">
        <h2 id="biomarkers-title" className="font-semibold md:text-16">
          {copy.title}
        </h2>
        <Eyebrow as="span" variant="card" className="max-md:hidden">
          {formatShortMonthYear(drawn)}
        </Eyebrow>
      </div>
      <p className="flex items-baseline gap-2">
        <span className="font-heading text-44 leading-flat tracking-display">
          {biomarkers.total}
        </span>
        <span className="font-label text-12 text-text-muted">{copy.tested}</span>
      </p>
      <StatusChart counts={biomarkers.counts} label={copy.chartLabel} className="mt-auto" />
      <div className="flex flex-wrap items-baseline justify-between gap-x-3 gap-y-1">
        {since ? (
          <p className="font-label text-12">
            {biomarkers.improved > 0 ? <span aria-hidden="true">↑ </span> : null}
            {copy.improved(biomarkers.improved, since)}
          </p>
        ) : null}
        <PageLink to={results} className={cn(textLinkClassName, 'text-13')}>
          {copy.viewAll}
          <SoonLabel to={results} className="ml-1.5" />
        </PageLink>
      </div>
    </Card>
  );
}
