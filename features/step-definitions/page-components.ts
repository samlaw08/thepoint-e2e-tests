/** Gherkin component names mapped to DOM selectors (EN site). */
export const PAGE_COMPONENTS: Record<string, string> = {
  'homepage hero banner': '.home_banner',
  'homepage hero carousel': '.home_banner .swiper-container',
  'homepage carousel pagination': '.home_banner .swiper-pagination',
  'homepage carousel next button': '.home_banner .swiper-button-next',
  'homepage carousel prev button': '.home_banner .swiper-button-prev',
  'homepage important notice banner': '.notice_banner',
  'homepage notice learn more link': '.notice_banner a:visible',
  'homepage site logo': '.site-header a.link-logo:visible',
  'homepage main content': '.site-main',
  'homepage about section': '.section1',
  'homepage earn points section': '.section2',
  'homepage earn section title': '.section2 .section_title',
  'homepage redeem section': '.section3',
  'homepage redeem section title': '.section3 .section_title',
  'homepage rewards highlights section': '.section4',
  'homepage rewards section title': '.section4 .section_title',
  'homepage discover more link': 'a.point_more',

  'earn page main content': '.module-main.module-content',
  'earn page section heading': '.section_title',

  'reward page main content': '.module-main.module-content',
  'reward page section heading': '.section_title',

  'Gold privileges main content': '.module-main.module-content',
  'Gold tier content block': '.gold',

  'promotions page title': '.section_title',
  'promotions carousel': '#section1-slide.swiper-container',

  'parking page main content': '.module-main.module-content',
  'parking section heading': '.section_title',

  'registration form wrapper': '.module-main .form-wrapper:visible',
  'registration step container': '.module-main .step-list:visible',

  'FAQ main content': '.module-main.module-content',
  'privacy policy main content': '.module-main.module-content',
  'terms main content': '.module-main.module-content',

  'site header': '.site-header',
  'site footer': '.site-footer',
  'main navigation menu': '.menu-content',
  'language switcher': '.site-header .lang-list, .site-header',
  'page loading mask': '.page-loading',
};

export const PAGE_TITLE_CHECKS: Record<string, { selector: string; exact?: string }> = {
  'promotions page title': { selector: '.section_title', exact: 'The Latest Offers and Promotion' },
  'privacy policy page title': { selector: '.section_title', exact: 'Privacy Policy Statement' },
  'registration page title': { selector: 'h1', exact: 'Member Registration' },
};

export function resolveComponent(name: string): string {
  const selector = PAGE_COMPONENTS[name];
  if (!selector) {
    throw new Error(`Unknown page component "${name}".`);
  }
  return selector;
}
