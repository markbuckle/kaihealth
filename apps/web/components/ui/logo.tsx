import Link from 'next/link';
import { cn } from '../../lib/cn';
import { routes, siteConfig } from '../../lib/config';
import { logoSource } from '../../lib/logo';

export const logoVariants = ['default', 'dashboard'] as const;
export type LogoVariant = (typeof logoVariants)[number];

// The landing logos are sized by width, so the lettering fills the space it is given. Its two
// files share one viewBox, so either look draws it at the same size and place.
const sizes: Record<LogoVariant, string> = {
  default: 'h-auto w-38 lg:w-50',
  dashboard: 'h-8 w-auto lg:h-10',
};

// The images are read from design/logos. They are data URIs that next/image cannot optimise.
function LogoImage({
  name,
  variant,
  className,
}: {
  name: Parameters<typeof logoSource>[0];
  variant: LogoVariant;
  className?: string;
}) {
  return (
    // biome-ignore lint/performance/noImgElement: see above
    <img src={logoSource(name)} alt={siteConfig.name} className={cn(sizes[variant], className)} />
  );
}

export function Logo({
  variant = 'default',
  href = routes.home,
  className,
}: {
  variant?: LogoVariant;
  href?: string;
  className?: string;
}) {
  return (
    <Link href={href} className={cn('inline-flex min-h-11 items-center', className)}>
      {variant === 'dashboard' ? (
        // both are in the page and CSS shows the one for the theme, so there is no flash
        <>
          <LogoImage
            name="dashboardLight"
            variant={variant}
            className="in-data-[theme=dark]:hidden"
          />
          <LogoImage
            name="dashboardDark"
            variant={variant}
            className="hidden in-data-[theme=dark]:block"
          />
        </>
      ) : (
        // the same for the landing page's original look, which brings back its first logo
        <>
          <LogoImage name="landing" variant={variant} className="original:hidden" />
          <LogoImage name="landingOriginal" variant={variant} className="hidden original:block" />
        </>
      )}
    </Link>
  );
}
