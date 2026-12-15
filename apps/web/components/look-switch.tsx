'use client';

import Link from 'next/link';
import { useSearchParams } from 'next/navigation';
import { useEffect, useRef, useState } from 'react';
import { lookSwitch } from '../content/site';
import { cn } from '../lib/cn';
import { type Look, lookHrefs, parseLook } from '../lib/look';
import { Icon } from './ui/icon';
import { iconButtonClassName } from './ui/icon-button';

const linkClassName = iconButtonClassName(
  'bare',
  'kai-motion-trigger text-text-muted hover:text-text',
);

// the link on each look leads to the other; its clock's arrow turns back to the original, and the
// mirrored clock turns forward to the current look
const links: Record<Look, { to: Look; label: string; mirror?: string }> = {
  current: { to: 'original', label: lookSwitch.toOriginal },
  original: { to: 'current', label: lookSwitch.toCurrent, mirror: '-scale-x-100' },
};

type Phase = 'idle' | 'out' | 'in';

// Switches the landing page between its current and original look (lib/look.ts). It shows only
// on the landing page, prefetches the other look and keeps the scroll position.
// A click spins the clock as it collapses to nothing, then the other look's clock grows back
// from small into place (kai-turn in globals.css). The icon runs on its own state, so it swaps
// the moment the collapse ends rather than when the next page has loaded. Back and forward
// change the URL without a click, and bring the icon in line with it.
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
          // with reduced motion the icon just swaps when the page does
          if (!window.matchMedia('(prefers-reduced-motion: reduce)').matches) setPhase('out');
        }}
        className={linkClassName}
      >
        <span className={cn('inline-flex', link.mirror)}>
          <span
            className={cn(
              'inline-flex',
              phase === 'out' && 'kai-turn-out',
              phase === 'in' && 'kai-turn-in',
            )}
            onAnimationEnd={(event) => {
              // the hands' hover sweep ends here too; only the turn moves the switch on
              if (event.target !== event.currentTarget) return;
              if (phase === 'out') {
                setShown(link.to);
                setPhase('in');
              } else setPhase('idle');
            }}
          >
            <Icon name="history" />
          </span>
        </span>
      </Link>
    </div>
  );
}
