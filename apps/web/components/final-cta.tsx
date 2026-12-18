import { finalCta } from '../content/landing';
import type { Look } from '../lib/look';
import { AccentText } from './ui/accent-text';
import { ButtonLink } from './ui/button';
import { Eyebrow } from './ui/eyebrow';
import { Ribbon } from './ui/ribbon';

// The ribbon starts in the section above and runs down past this one, so it sits beside the
// section rather than inside its clipping. A window of its own clips it instead: from lg that
// spans from 6.5rem up into the section above (inside its bottom padding) to 2.5rem down into
// the footer. Without the window the ribbon reaches past the footer and lengthens the page.
// The section above and the footer sit in front of the ribbon (both are z-20), so it seems to
// slide out from under one and tuck in behind the other.
// On small screens the window covers the space above the text instead.
const ribbonWindow =
  'pointer-events-none absolute inset-x-0 z-10 -top-14 h-74 overflow-hidden lg:-top-26 lg:-bottom-10 lg:h-auto';

// The canvas keeps the scene camera's 2:3 frame and takes its size from its height. The part of
// the scene above the footer fills the top 11/15 of that frame, so the frame is 15/11 of the
// window's height. On small screens it fades out at the window's bottom edge.
// From xl, where the text column sits far enough right, the ribbon is zoomed in 1.35x so more
// of its detail shows. The canvas itself grows (so it stays sharp) and is shifted back by the
// translate, which keeps the point 30% across and 10% down the frame fixed: the tip still
// slides out from under the section above in the same place.
// one-off: the offsets, fade stops and zoom were set by eye against the section paddings
const ribbonFrame =
  'aspect-[2/3] h-[calc(100%*15/11)] xl:h-[calc(100%*15/11*1.35)] xl:-translate-x-[7.8%] xl:-translate-y-[2.6%] [mask-image:linear-gradient(to_bottom,black_66.4%,transparent_73.3%)] lg:[mask-image:none]';

export function FinalCta({ look }: { look: Look }) {
  return (
    <div className="relative">
      <section
        data-theme="dark"
        aria-labelledby="final-cta-title"
        className="relative overflow-hidden bg-page px-gutter pb-section-y text-text lg:min-h-125 lg:py-22"
      >
        <div className="h-60 lg:hidden" />
        <div className="relative z-20 mx-auto grid max-w-content pt-10 lg:grid-cols-2 lg:pt-0">
          <div className="flex flex-col items-start gap-6 lg:col-start-2 lg:gap-7">
            <Eyebrow>{finalCta.eyebrow}</Eyebrow>
            <h2
              id="final-cta-title"
              className="text-balance font-heading text-56 leading-display tracking-display lg:text-96"
            >
              <AccentText text={finalCta.title} />
            </h2>
            <p className="max-w-md text-pretty text-17 text-text-muted lg:text-20">
              {finalCta.lead}
            </p>
            <div className="flex flex-wrap items-center gap-5 pt-2">
              <ButtonLink href={finalCta.cta.href}>{finalCta.cta.label}</ButtonLink>
              <span className="font-label text-13 text-text-muted tracking-caption">
                {finalCta.priceNote}
              </span>
            </div>
          </div>
        </div>
      </section>
      <div className={ribbonWindow}>
        <Ribbon variant="cta" look={look} className={ribbonFrame} />
      </div>
    </div>
  );
}
