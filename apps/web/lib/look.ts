import { routes } from './config';

// The landing page has two looks: the current one, and the original from before the dashboard's
// colours came to it. The header switch picks one through the URL, so nothing is stored. The page
// marks itself with data-look, which the original: variant in globals.css and tokens.css key off.
export const looks = ['current', 'original'] as const;
export type Look = (typeof looks)[number];

export function parseLook(value: string | string[] | undefined): Look {
  return value === 'original' ? 'original' : 'current';
}

export const lookHrefs: Record<Look, string> = {
  current: routes.home,
  original: `${routes.home}?look=original`,
};

// the sample result cards wear the dashboard's own look now, and a plain one in the original
export const lookFinishes = { current: 'dashboard', original: 'plain' } as const;
