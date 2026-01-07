# Design Guidelines: Earnings Platform Web Application

## Design Approach
**System:** Material Design 3 + Modern Fintech Aesthetics (Stripe, Wise, Revolut inspiration)
**Rationale:** Financial applications demand trust, clarity, and efficiency. Material Design 3 provides robust patterns for data-heavy interfaces while fintech aesthetics add polish and credibility.

## Color System
**Primary Palette:**
- Primary: Indigo (600-700 range) - conveys trust and professionalism
- Success: Emerald (500-600) - earnings, approvals, positive actions
- Warning: Amber (500-600) - pending states
- Danger: Rose (500-600) - rejections, critical actions
- Neutral: Slate gray (50-900 scale) - backgrounds, text, borders

**Surface Treatment:**
- Background: Slate-50 for main areas
- Cards: White with subtle shadow-sm
- Sidebar/Headers: White with border-b
- Hover states: Slate-100
- Focus rings: Primary color with ring-2

## Typography System
**Fonts:** Inter (headings, UI) + Roboto Mono (financial numbers)

**Hierarchy:**
- Page Titles: text-3xl font-semibold tracking-tight
- Section Headers: text-xl font-semibold
- Card Titles: text-base font-semibold
- Body: text-sm font-normal
- Captions/Labels: text-xs font-medium uppercase tracking-wide
- Financial Numbers: font-mono text-2xl font-semibold tabular-nums

## Layout & Spacing
**Units:** Tailwind 3, 4, 6, 8, 12, 16
- Card padding: p-6 (desktop), p-4 (mobile)
- Section spacing: space-y-8
- Grid gaps: gap-6
- Form fields: space-y-4
- Container: max-w-7xl mx-auto px-4

## Component Library

### Navigation
**User Portal:** Fixed top nav (h-16) with logo left, wallet balance (large, bold) center-right, avatar dropdown right. Subtle shadow-sm on scroll.

**Admin Portal:** Fixed left sidebar (w-64) with collapsed state (w-16 icons-only), expandable menu groups with chevron indicators, active state with subtle primary background. Top bar with breadcrumb trail and global search.

### Dashboard Cards
**Metric Cards:** Grid layout (3-col desktop, 1-col mobile), white background, rounded-xl, p-6, hover:shadow-md transition. Layout: Icon (w-12 h-12 in primary-50 background circle), metric value (text-3xl font-mono), label (text-sm text-gray-600), trend arrow with percentage change.

**Stats Grid:** 4 key metrics prominently displayed, use gradient background for featured metric (wallet balance), others standard white.

### Data Tables
**Structure:** Sticky header (bg-white shadow-sm), alternating row backgrounds (even:bg-slate-50), hover:bg-slate-100 on rows, right-aligned numerical columns with font-mono.

**Actions Column:** Icon buttons group (edit, view, delete) with tooltips, spacing-x-2.

**Status Badges:** Rounded-full px-3 py-1, colored backgrounds with darker text, icons inline.

**Pagination:** Bottom bar with "Showing X-Y of Z" left, page numbers center, rows-per-page selector right.

### Forms & Inputs
**Field Structure:** Label (text-sm font-medium mb-2), input (border rounded-lg px-4 py-2.5 focus:ring-2 focus:border-primary), helper text below (text-xs text-gray-500).

**Input States:** Default border-gray-300, focus border-primary with ring-primary-100, error border-red-500 with red ring.

**Button Hierarchy:**
- Primary: bg-primary-600 hover:bg-primary-700 shadow-sm
- Secondary: border-2 border-gray-300 hover:border-gray-400
- Danger: bg-red-600 hover:bg-red-700
- All buttons: rounded-lg px-6 py-2.5 font-medium transition-all

### Package Cards
Grid (3-col desktop), each card with gradient border on hover, white background, p-8. Structure: Badge ("Popular" on recommended), package name (text-2xl font-bold), price (text-4xl font-mono), reward percentage (large colored text), feature list with checkmark icons, duration badge, CTA button full-width at bottom.

### Payment Method Selection
Grid cards showing logos/icons (large, centered), method name, brief instruction text, status indicator, "Select" button. Active selection with thick primary border and checkmark icon overlay.

### Transaction Timeline
Date group headers (sticky), each transaction row with icon (circle background), description (truncated with tooltip), amount (right-aligned, font-mono, colored based on type), timestamp (text-xs gray).

### Support Tickets
**List View:** Each ticket as card with subject (font-semibold), preview (text-sm gray, truncated), status badge, timestamp, unread indicator dot.

**Detail View:** Chat-style with message bubbles (admin: gray background left-aligned, user: primary-50 right-aligned), timestamps, status updates as centered dividers.

## Page Layouts

### Authentication Pages
Centered card (max-w-md), logo top-center (h-12), title + subtitle, form with spacing-6, primary CTA full-width, secondary links below, trust indicators in footer (security badge, user count).

### User Dashboard
Welcome header with name and current package badge, 3-metric grid (balance, pending, total earned), active package progress card with linear progress bar and countdown timer, quick actions grid (4 buttons with icons), recent transactions list (last 5 with "View All" link).

### Package Marketplace
Hero section with value proposition text, filter/sort bar, package grid with comparison focus, FAQ accordion at bottom, trust signals (user testimonials as small cards).

### Admin Analytics
KPI summary row (4 cards), charts section (revenue graph, user growth), tables section (recent transactions, pending requests), export/filter controls top-right.

### Withdrawal Flow
Multi-step process with progress indicator at top, step 1: amount selector with balance shown prominently, step 2: method grid selection, step 3: confirmation summary card, success state with transaction ID and status tracker.

## Responsive Behavior
**Mobile (<768px):** Stack all grids to single column, hamburger menu for admin nav, bottom navigation for user portal.
**Tablet (768-1024px):** 2-column grids, condensed sidebar.
**Desktop (>1024px):** Full specified layouts.

## Images
**Icons:** Heroicons (CDN) for all UI icons
**Payment Logos:** Font Awesome for brand icons (mobile money, crypto)
**Empty States:** Minimalist line illustrations (max 200x200px) for no-data states
**No Hero Images:** This is a utility dashboard, not marketing. Focus on data clarity.

## Trust Elements
- SSL badge in footer
- Transaction ID display (font-mono, copyable)
- "Admin Verified" checkmark on instructions
- Clear pending state explanations
- Activity timestamps everywhere
- Two-factor authentication indicators

## Animations
**Purposeful Only:**
- Loading states: Subtle spinner
- Toast notifications: Slide from top-right, auto-dismiss 4s
- Button interactions: Scale-95 on active
- Transitions: 200ms ease for all state changes
- NO decorative scroll effects