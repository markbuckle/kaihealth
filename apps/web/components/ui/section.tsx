import type { ReactNode } from 'react';
import { cn } from '../../lib/cn';
import { AccentText } from './accent-text';
import { Eyebrow } from './eyebrow';
import { Wave } from './wave';

export const sectionVariants = ['page', 'canvas', 'sand', 'slate'] as const;
export type SectionVariant = (typeof sectionVariants)[number];

// the colour theme each band sets for everything inside it; page keeps the theme it sits in
const themes: Record<SectionVariant, string | undefined> = {
  page: undefined,
  canvas: 'canvas',
  sand: 'sand',
  slate: 'slate',
};

// Which edges of a band curve into the canvas band beside it. The original look keeps them
// straight. The bottom wave is the top one turned round, so the two edges never mirror each other.
export const sectionEdges = ['straight', 'wave-top', 'wave-both'] as const;
export type SectionEdge = (typeof sectionEdges)[number];

const waveClassName = 'absolute inset-x-0 h-8 w-full original:hidden lg:h-14';

type SectionProps = {
  id?: string;
  variant?: SectionVariant;
  edge?: SectionEdge;
  labelledBy?: string;
  className?: string;
  containerClassName?: string;
  children: ReactNode;
};

// A full-width band with the page gutter and a centred content column.
export function Section({
  id,
  variant = 'page',
  edge = 'straight',
  labelledBy,
  className,
  containerClassName,
  children,
}: SectionProps) {
  return (
    <section
      id={id}
      data-theme={themes[variant]}
      aria-labelledby={labelledBy}
      className={cn(
        'scroll-mt-4 bg-page px-gutter py-section-y text-text',
        edge !== 'straight' && 'relative',
        className,
      )}
    >
      {edge !== 'straight' ? <Wave variant="band" className={cn(waveClassName, 'top-0')} /> : null}
      {edge === 'wave-both' ? (
        <Wave variant="band" className={cn(waveClassName, 'bottom-0 rotate-180')} />
      ) : null}
      <div className={cn('mx-auto max-w-content', containerClassName)}>{children}</div>
    </section>
  );
}

export const sectionHeadingVariants = ['narrow', 'wide'] as const;
export type SectionHeadingVariant = (typeof sectionHeadingVariants)[number];

// both are centred; narrow caps the title so it breaks onto two balanced lines
const headingVariants: Record<SectionHeadingVariant, string> = {
  narrow: 'max-w-heading',
  wide: 'max-w-none',
};

type SectionHeadingProps = {
  id: string;
  eyebrow?: string;
  title: string;
  lead?: string;
  variant?: SectionHeadingVariant;
  className?: string;
};

export function SectionHeading({
  id,
  eyebrow,
  title,
  lead,
  variant = 'narrow',
  className,
}: SectionHeadingProps) {
  return (
    <div className={cn('flex flex-col items-center gap-5 text-center', className)}>
      {eyebrow ? <Eyebrow>{eyebrow}</Eyebrow> : null}
      <h2
        id={id}
        className={cn(
          'text-balance font-heading text-40 leading-display tracking-display md:text-56 lg:text-64',
          headingVariants[variant],
        )}
      >
        <AccentText text={title} />
      </h2>
      {lead ? (
        <p className="max-w-lg text-pretty text-17 text-text-muted lg:text-18">{lead}</p>
      ) : null}
    </div>
  );
}
