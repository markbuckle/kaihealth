import { cn } from '../../lib/cn';

export const crystalBallVariants = ['sky', 'terracotta'] as const;
export type CrystalBallVariant = (typeof crystalBallVariants)[number];

// each variant names the light at the ball's heart and the deeper colour at its edge
const variants: Record<CrystalBallVariant, string> = {
  sky: '[--orb-light:var(--color-sky-300)] [--orb-deep:color-mix(in_srgb,var(--color-sky-300)_35%,var(--color-indigo-700))]',
  terracotta: '[--orb-light:var(--color-trial-button-dark)] [--orb-deep:var(--color-trial-accent)]',
};

// A small glass ball with light swirling inside it (.kai-orb in globals.css). Decorative, so it
// is hidden from screen readers; the control around it carries the label.
export function CrystalBall({
  variant,
  className,
}: {
  variant: CrystalBallVariant;
  className?: string;
}) {
  return (
    <span aria-hidden="true" className={cn('kai-orb size-5', variants[variant], className)} />
  );
}
