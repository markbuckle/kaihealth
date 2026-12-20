'use client';

import Link from 'next/link';
import { useSearchParams } from 'next/navigation';
import { useEffect, useRef, useState } from 'react';
import { lookSwitch } from '../content/site';
import { cn } from '../lib/cn';
import { type Look, lookHrefs, parseLook } from '../lib/look';
import { CrystalBall, type CrystalBallVariant } from './ui/crystal-ball';
import { iconButtonClassName } from './ui/icon-button';

const linkClassName = iconButtonClassName('bare', 'kai-motion-trigger');

// the link on each look leads to the other, as a ball in that look's colour: the original's sky
// blue on the current look, and the current look's terracotta on the original
const links: Record<Look, { to: Look; label: string; ball: CrystalBallVariant }> = {
  current: { to: 'original', label: lookSwitch.toOriginal, ball: 'sky' },
  original: { to: 'current', label: lookSwitch.toCurrent, ball: 'terracotta' },
};

type Phase = 'idle' | 'out' | 'in';

// Switches the landing page between its current and original look (lib/look.ts). It shows only
// on the landing page, prefetches the other look and keeps the scroll position.
// A click spins the ball as it collapses to nothing, then the other look's ball grows back
// from small into place (kai-turn in globals.css). The ball runs on its own state, so it swaps
// the moment the collapse ends rather than when the next page has loaded. Back and forward
// change the URL without a click, and bring the ball in line with it.
export function LookSwitch() {
  const look = parseLook(useSearchParams().get('look') ?? undefined);
  const [shown, setShown] = useState<Look>(look);
  const [phase, setPhase] = useState<Phase>('idle');
  // read by the effect below, which should run when the URL changes and not when the turn does
  const turning = useRef(false);
  turning.current = phase !== 'idle';

  useEffect(() => {
    if (!turning.current) setShown(look);
  }, [look]);

  const link = links[shown];
  return (
    <div className="hidden landing:flex">
      <Link
        href={lookHrefs[link.to]}
        scroll={false}
        prefetch
        aria-label={link.label}
        title={link.label}
        onClick={() => {
          // with reduced motion the ball just swaps when the page does
          if (!window.matchMedia('(prefers-reduced-motion: reduce)').matches) setPhase('out');
        }}
        className={linkClassName}
      >
        <span
          className={cn(
            'inline-flex',
            phase === 'out' && 'kai-turn-out',
            phase === 'in' && 'kai-turn-in',
          )}
          onAnimationEnd={(event) => {
            // the ball's inner swirl never ends, but only the turn may move the switch on
            if (event.target !== event.currentTarget) return;
            if (phase === 'out') {
              setShown(link.to);
              setPhase('in');
            } else setPhase('idle');
          }}
        >
          <CrystalBall variant={link.ball} />
        </span>
      </Link>
    </div>
  );
}
