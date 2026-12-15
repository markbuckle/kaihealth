import { DashboardPreview } from '../../components/dashboard-preview';
import { Faq } from '../../components/faq';
import { FinalCta } from '../../components/final-cta';
import { Hero } from '../../components/hero';
import { HowItWorks } from '../../components/how-it-works';
import { Membership } from '../../components/membership';
import { Trust } from '../../components/trust';
import { WhatWeTest } from '../../components/what-we-test';
import { parseLook } from '../../lib/look';

export default async function HomePage({
  searchParams,
}: {
  searchParams: Promise<{ look?: string | string[] }>;
}) {
  const look = parseLook((await searchParams).look);
  return (
    <div data-look={look} className="contents">
      <Hero look={look} />
      <HowItWorks />
      <DashboardPreview look={look} />
      <WhatWeTest />
      <Trust />
      <Membership />
      <Faq />
      <FinalCta look={look} />
    </div>
  );
}
