import { showcaseCounts, showcaseSeries } from '../content/demo/showcase';
import { hero } from '../content/landing';
import { cn } from '../lib/cn';
import { formatValue } from '../lib/health/results';
import { statusLabels } from '../lib/health/status';
import { statuses } from '../lib/health/types';
import { type Look, lookFinishes } from '../lib/look';
import { BiomarkerCard, type BiomarkerCardFinish, biomarkerFinishes } from './ui/biomarker-card';
import { Card } from './ui/card';
import { Chip } from './ui/chip';
import { Eyebrow } from './ui/eyebrow';
import { StatusPill } from './ui/status-pill';
import { statusFill } from './ui/status-tones';

const copy = hero.dashboard;

// one-off: the 5 to 4 column split matches the wireframe
const resultsColumns = 'grid-cols-[5fr_4fr]';

// A picture of the product built from synthetic sample data. It sits in the dark hero
// but wears the real dashboard's light look, so data-style brings that look's colours and fonts.
// The landing page's original look keeps it plain, in the light theme alone.
export function HeroDashboard({ look, className }: { look: Look; className?: string }) {
  const finish = lookFinishes[look];
  return (
    <figure
      data-style={look === 'current' ? 'app' : undefined}
      data-theme="light"
      aria-label="Example dashboard showing synthetic sample results"
      className={cn('w-full max-w-sm font-body text-text lg:max-w-dashboard', className)}
    >
      <CompactDashboard finish={finish} />
      <FullDashboard finish={finish} />
    </figure>
  );
}

function CompactDashboard({ finish }: { finish: BiomarkerCardFinish }) {
  const finished = biomarkerFinishes[finish];
  return (
    <Card className="px-5 pt-5 pb-2 lg:hidden">
      <div className="flex items-baseline justify-between pb-3.5">
        <p className={cn('text-16', finished.title)}>{copy.title}</p>
        <Eyebrow as="span" variant="card" className="text-10">
          {copy.sampleLabel}
        </Eyebrow>
      </div>
      <ul>
        {showcaseSeries.map(({ biomarker, observations }) => {
          const latest = observations.at(-1);
          if (!latest) return null;
          const { status } = latest.interpretation;
          return (
            <li
              key={biomarker.id}
              className="flex items-center gap-2.5 border-border border-t py-3"
            >
              <span className="flex-1 text-14">{biomarker.name}</span>
              <span className="font-label text-13">
                {formatValue(biomarker, latest.valueQuantity.value)}
              </span>
              <StatusPill
                variant={finished.status}
                status={status}
                className={finished.statusClassName}
              />
            </li>
          );
        })}
      </ul>
    </Card>
  );
}

function FullDashboard({ finish }: { finish: BiomarkerCardFinish }) {
  const finished = biomarkerFinishes[finish];
  const [featured, ...others] = showcaseSeries;
  const total = statuses.reduce((sum, status) => sum + showcaseCounts[status], 0);

  return (
    <Card className="hidden overflow-hidden lg:block">
      <div className="flex h-16 items-center justify-between border-border border-b px-7">
        <p className={cn('text-17', finished.title)}>{copy.title}</p>
        <div className="flex gap-1">
          {copy.tabs.map((tab, index) => (
            <Chip
              key={tab}
              variant={finish === 'dashboard' ? 'ghost' : 'ghost-solid'}
              selected={index === 0}
            >
              {tab}
            </Chip>
          ))}
        </div>
      </div>
      <div className="flex">
        <div className="flex w-75 shrink-0 flex-col gap-5 border-border border-r p-7">
          <p className="flex flex-col gap-1.5">
            <span className={cn('text-56 leading-flat', finished.number)}>{total}</span>
            <span className="text-14 text-text-muted">{copy.totalLabel}</span>
          </p>
          <div aria-hidden="true" className="flex gap-0.75">
            {statuses.map((status) => (
              <span
                key={status}
                className={cn('h-2 rounded-pill', statusFill[status])}
                style={{ flexGrow: showcaseCounts[status] }}
              />
            ))}
          </div>
          <ul className="border-border border-b">
            {statuses.map((status) => (
              <li
                key={status}
                className="flex items-center gap-2.5 border-border border-t py-3 text-15"
              >
                <span
                  aria-hidden="true"
                  className={cn('size-2.5 rounded-round', statusFill[status])}
                />
                <span className="flex-1">{statusLabels[status]}</span>
                <span className="font-label">{showcaseCounts[status]}</span>
              </li>
            ))}
          </ul>
          <Eyebrow variant="card">{copy.sampleLabel}</Eyebrow>
        </div>
        {/* outside the dashboard's look the canvas is the light surface grey and has no glow */}
        <div
          className={cn(
            'grid min-w-0 flex-1 items-start gap-4 bg-canvas bg-(image:--canvas-glow) bg-no-repeat p-7',
            resultsColumns,
          )}
        >
          {featured ? (
            <BiomarkerCard series={featured} finish={finish} sampleLabel={copy.sampleLabel} />
          ) : null}
          <div className="flex flex-col gap-4">
            {others.map((series) => (
              <BiomarkerCard
                key={series.biomarker.id}
                series={series}
                finish={finish}
                variant="compact"
              />
            ))}
          </div>
        </div>
      </div>
    </Card>
  );
}
