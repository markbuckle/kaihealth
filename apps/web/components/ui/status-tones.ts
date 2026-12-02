import type { Status } from '../../lib/health/types';

// The solid fill for each status, for dots, bars and other chart marks. Status colours never
// carry text (see design/README.md), so there is no text tone here.
export const statusFill: Record<Status, string> = {
  optimal: 'bg-status-good',
  'in-range': 'bg-status-neutral',
  borderline: 'bg-status-warn',
  'out-of-range': 'bg-status-flag',
};
