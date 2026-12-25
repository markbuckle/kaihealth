// The brand name is a working name. Change it here and nowhere else.
export const siteConfig = {
  name: 'Kai Health',
  description:
    'A portfolio concept for a Canadian preventive-health membership. Not a real testing service.',
  locale: 'en-CA',
} as const;

// Each logo is the newest file in design/logos whose name starts with its prefix, so a new
// version (kai-health-logo-trial-dark-v2.svg) is picked up with no code change. To use another
// file, change the prefix.
export const logoFiles = {
  landing: 'kai-health-logo-trial-dark',
  // the landing page's original look (lib/look.ts)
  landingOriginal: 'kai-health-logo-blue',
  // the dashboard picks one for its light or dark theme
  dashboardLight: 'kai-health-logo-trial',
  dashboardDark: 'kai-health-logo-trial-dark',
} as const;

export const routes = {
  home: '/',
  // every call to action points here until the product exists
  comingSoon: '/coming-soon',
  // the member dashboard; its pages and their ready flags are in content/dashboard-nav.ts
  dashboard: '/dashboard',
} as const;

// section ids on the home page, shared by the sections and the links that point at them
export const sectionIds = {
  howItWorks: 'how-it-works',
  whatWeTest: 'what-we-test',
  membership: 'membership',
  faq: 'faq',
} as const;

export const featureFlags = {
  // the styleguide is a development tool, so it is off in production builds
  styleguide: process.env.NODE_ENV !== 'production',
  // the dashboard is a public demo with synthetic data until sign-in exists
  demoDashboard: true,
} as const;

// The member the demo dashboard shows, by its id in the database. It comes from the environment
// (see .env.example), so no member is named in the code. A function, so it stays out of the
// browser bundle, which shares this file.
export function demoMemberId(): string {
  const id = process.env.DEMO_MEMBER_ID;
  if (!id) throw new Error('DEMO_MEMBER_ID is not set. See apps/web/.env.example.');
  // checked here so a bad value never reaches Postgres, whose error would repeat it in logs
  if (!/^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i.test(id)) {
    throw new Error('DEMO_MEMBER_ID is not a valid id. See apps/web/.env.example.');
  }
  return id;
}
