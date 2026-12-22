// SYNTHETIC DEMO DATA. An invented member and clinician for the demo dashboard.
// None of this belongs to a real person and none of it is medical guidance.

// the same member's id in the database, fixed in supabase/seed.sql
export const demoMemberId = '7f3c9a52-4d1e-4b8a-9c61-2e5f0a7b8d14';

export const demoMember = {
  firstName: 'Alex',
  lastName: 'Morgan',
  unreadNotifications: 2,
} as const;

// an invented person with a real credential, so the demo reads like the product would
export const demoClinician = { name: 'Jordan Lee', credential: 'NP' } as const;

export const demoClinicianName = `${demoClinician.name}, ${demoClinician.credential}`;
