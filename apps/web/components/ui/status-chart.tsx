import { cn } from '../../lib/cn';
import { statusLabels } from '../../lib/health/status';
import { type Status, statuses } from '../../lib/health/types';
import { statusFill } from './status-tones';

export const statusChartVariants = ['columns'] as const;
export type StatusChartVariant = (typeof statusChartVariants)[number];

const variants: Record<StatusChartVariant, { plot: string; count: string; bar: string }> = {
  // one column per status, best first, each with its count on top
  columns: {
    plot: 'h-32 md:h-36',
    count: 'text-28 md:text-32',
    bar: 'mt-1.5 rounded-xs',
  },
};

// How many results have each status. Every count and label is written out, so the bars are
// drawing only and never the sole carrier of the status. In each column the space above the
// count and the bar below it share what the count leaves, in the ratio of the count to the
// largest one, so the bars scale with no measuring.
export function StatusChart({
  counts,
  label,
  variant = 'columns',
  className,
}: {
  counts: Record<Status, number>;
  label: string;
  variant?: StatusChartVariant;
  className?: string;
}) {
  const styles = variants[variant];
  const most = Math.max(1, ...statuses.map((status) => counts[status]));
  return (
    <ul aria-label={label} className={cn('grid grid-cols-4 gap-2 md:gap-3', className)}>
      {statuses.map((status) => (
        <li key={status} className="flex flex-col gap-2">
          <span className={cn('flex flex-col border-border border-b', styles.plot)}>
            <span
              aria-hidden="true"
              className="basis-0"
              style={{ flexGrow: most - counts[status] }}
            />
            <span className={cn('font-heading leading-flat tracking-display', styles.count)}>
              {counts[status]}
            </span>
            <span
              aria-hidden="true"
              className={cn('basis-0', styles.bar, statusFill[status])}
              style={{ flexGrow: counts[status] }}
            />
          </span>
          <span className="font-label text-11 text-text-muted leading-snug md:text-12">
            {statusLabels[status]}
          </span>
        </li>
      ))}
    </ul>
  );
}
