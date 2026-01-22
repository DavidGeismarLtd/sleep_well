# Product Details Page - Implementation Guide

## Overview

A premium, conversion-focused product landing page for "The Sleep Upgrade™" that builds desire and showcases the product before directing users to checkout.

**Route:** `/sleep-upgrade`

---

## Page Structure

### 1. Hero Section
- **Full-screen hero** with product image placeholder and brand messaging
- **Large typography:** "The Sleep Upgrade™" in 5xl-7xl font size
- **Value proposition:** "Sleep is not recovery. Sleep is an upgrade."
- **Primary CTA:** "Begin Your Upgrade" button linking to checkout
- **Trust signals:** 30-day guarantee, Cancel anytime

### 2. What's Inside Section
- **4-column grid** (2 columns on mobile) showcasing box contents:
  - **The Mask** - Total sensory shutdown
  - **Sleep Patches** - Transdermal delivery system
  - **Wind-Down Formula** - Subtle, precise blend
  - **The Ritual Card** - Step-by-step protocol
- **Hover effects** on cards for interactivity
- **Icon placeholders** for each item

### 3. Philosophy Section
- **Centered messaging** with large typography
- **Brand positioning:** "This is not wellness. This is night ownership."
- **Value narrative:** Sleep as competitive advantage
- **Emotional connection:** Transformation, not just recovery

### 4. Social Proof Section
- **3 testimonials** in card layout
- **5-star ratings** displayed visually
- **Customer names and locations** for authenticity
- **Specific benefits** mentioned in each testimonial

### 5. Pricing Section
- **Side-by-side comparison** of purchase options
- **One-time purchase:** £149 (standard styling)
- **Monthly subscription:** £39/month (highlighted with "Most Popular" badge)
- **Feature lists** for each option with checkmarks
- **Clear CTAs** for both options
- **Trust footer:** "All prices in GBP. Secure checkout powered by Stripe."

### 6. FAQ Section
- **5 common questions** answered:
  - How quickly will I see results?
  - Is this safe?
  - Can I cancel my subscription?
  - What if it doesn't work for me?
  - How is this different from other sleep products?
- **Clean, readable format** with borders between questions

### 7. Final CTA Section
- **Large heading:** "Own your night."
- **Scarcity messaging:** "Limited availability. Invitation only."
- **Primary CTA button** with enhanced styling (shadow, hover effects)
- **Trust badges:** Secure checkout, 30-day guarantee, Fast shipping

---

## Design Details

### Color Palette
- **Background:** #0a0a0a (deep black)
- **Cards:** #1a1a1a (dark gray)
- **Borders:** #2a2a2a, gray-800, gray-700
- **Text:** White headings, gray-300/400 body
- **Accents:** Green-400 for checkmarks, Yellow-500 for stars
- **CTA:** White background, black text (inverted)

### Typography
- **Headings:** 4xl-7xl, font-light
- **Body:** lg-xl, text-gray-300/400
- **Small text:** sm, text-gray-500

### Spacing
- **Section padding:** py-32 (generous vertical spacing)
- **Section borders:** border-t border-gray-900
- **Card padding:** p-8 to p-10
- **Grid gaps:** gap-8 to gap-16

### Interactive Elements
- **Hover states:** Border color changes, background lightening
- **Transitions:** All transitions use `transition-colors` or `transition-all`
- **Transform effects:** CTA buttons have `hover:-translate-y-1` for lift effect
- **Shadows:** `shadow-lg`, `shadow-xl`, `shadow-2xl` on CTAs

---

## Navigation Flow

### User Journey

1. **Waitlist Landing** (`/`)
   - User submits email OR clicks "Explore The Sleep Upgrade™"
   
2. **Product Details** (`/sleep-upgrade`)
   - User reads about product, sees pricing, reviews testimonials
   - Clicks any CTA button
   
3. **Checkout** (`/upgrade`)
   - User selects one-time or subscription
   - Completes Stripe checkout
   
4. **Success** (`/checkout/success`)
   - Confirmation and account access

### Entry Points to Product Page

1. **From waitlist page:** "Explore The Sleep Upgrade™" link
2. **After waitlist signup:** "Can't wait? Explore The Sleep Upgrade™" button
3. **Direct URL:** `/sleep-upgrade`

### Exit Points from Product Page

1. **Hero CTA:** "Begin Your Upgrade" → `/upgrade`
2. **Pricing CTAs:** "Get Started" or "Begin Your Ritual" → `/upgrade`
3. **Final CTA:** "Begin Your Upgrade" → `/upgrade`

---

## Content Strategy

### Brand Voice
- **Confident, not aggressive**
- **Minimal, precise language**
- **No fluff or marketing speak**
- **Direct statements of value**

### Key Messaging
- Sleep as upgrade, not recovery
- Night ownership, not wellness
- System, not supplement
- Designed, not just sold
- Transformation, not sedation

### Conversion Elements
- **Scarcity:** "Limited availability. Invitation only."
- **Social proof:** Real testimonials with names and locations
- **Guarantees:** 30-day money-back, no questions asked
- **Flexibility:** Cancel anytime, pause or resume
- **Speed:** "Ships in 2-3 days"
- **Security:** "Secure checkout powered by Stripe"

---

## Technical Implementation

### Controller
**File:** `app/controllers/products_controller.rb`

```ruby
class ProductsController < ApplicationController
  skip_before_action :require_authentication, only: [:show]

  def show
    @product = Product.find_by(name: "The Sleep Upgrade™")
    # Redirects to root if product not found
  end
end
```

### Route
**File:** `config/routes.rb`

```ruby
get "sleep-upgrade", to: "products#show", as: :product
```

### View
**File:** `app/views/products/show.html.erb`
- 350+ lines of premium, conversion-focused content
- Fully responsive with Tailwind CSS
- Turbo-compatible for smooth navigation

---

## SEO Considerations

### Meta Tags (To Add)
```erb
<% content_for :title, "The Sleep Upgrade™ - Transform Your Sleep | SleepWell" %>
<% content_for :description, "Sleep is not recovery. Sleep is an upgrade. Discover The Sleep Upgrade™ - a complete system for transforming your sleep and owning your night." %>
```

### Structured Data (To Add)
- Product schema with pricing
- Review schema for testimonials
- Organization schema for brand

---

## Mobile Optimization

### Responsive Breakpoints
- **Mobile:** Single column layouts, smaller typography
- **Tablet (md:):** 2-column grids, larger typography
- **Desktop:** Full layouts with 3-column grids

### Touch Targets
- All buttons and links have adequate padding (py-4, py-5)
- Hover states work on touch devices

---

## Performance Considerations

### Image Placeholders
- Currently using emoji placeholders (🌙, 😴, 🩹, 💧, 📋)
- **Replace with:**
  - High-quality product photography
  - Optimized WebP format
  - Lazy loading for below-fold images
  - Proper alt text for accessibility

### Loading Strategy
- Hero section loads first (above the fold)
- Below-fold sections can be lazy-loaded
- Turbo handles navigation smoothly

---

## A/B Testing Opportunities

### Elements to Test
1. **Hero CTA copy:** "Begin Your Upgrade" vs "Get Started" vs "Own Your Night"
2. **Pricing display:** Side-by-side vs stacked vs tabs
3. **Testimonial count:** 3 vs 6 vs carousel
4. **FAQ placement:** Before pricing vs after pricing
5. **Scarcity messaging:** "Limited availability" vs "Join 1,000+ customers"

---

## Future Enhancements

### Phase 2 Features
- [ ] Product image gallery with zoom
- [ ] Video testimonials
- [ ] Before/after sleep tracking data
- [ ] Live chat support widget
- [ ] Exit-intent popup with discount
- [ ] Scroll-triggered animations
- [ ] Sticky "Add to Cart" bar on scroll
- [ ] Customer photos/UGC section
- [ ] Comparison table vs competitors
- [ ] Scientific studies/research section

### Analytics to Track
- Time on page
- Scroll depth
- CTA click rates
- Exit points
- Conversion rate to checkout
- Mobile vs desktop performance

---

## Testing Checklist

- [ ] Page loads at `/sleep-upgrade`
- [ ] All CTAs link to `/upgrade`
- [ ] Responsive on mobile, tablet, desktop
- [ ] Hover effects work correctly
- [ ] Typography hierarchy is clear
- [ ] All sections display properly
- [ ] Navigation from waitlist works
- [ ] Product not found redirects to root
- [ ] Turbo navigation is smooth
- [ ] No console errors

---

## Content Updates

To update product content, edit:
- **Hero copy:** Lines 20-30 in `show.html.erb`
- **What's Inside:** Lines 60-110
- **Philosophy:** Lines 115-135
- **Testimonials:** Lines 140-170
- **Pricing:** Lines 180-270
- **FAQ:** Lines 280-320
- **Final CTA:** Lines 330-350

---

## Summary

The product details page serves as a **conversion-focused bridge** between the waitlist landing and checkout. It builds desire, establishes credibility, and addresses objections before asking for the sale.

**Key Success Metrics:**
- Increased time on site
- Higher conversion rate to checkout
- Lower bounce rate from waitlist
- More informed customers (fewer refunds)

The page maintains the brand's premium, minimal aesthetic while providing all the information needed to make a confident purchase decision.

