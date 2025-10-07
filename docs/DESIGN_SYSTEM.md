# Design System Documentation

## 🎨 Overview

The Restaurant Reservation System uses a comprehensive design system built with ViewComponent and Tailwind CSS. This system ensures consistency, maintainability, and scalability across the entire application.

## 🏗️ Architecture

### Component Hierarchy

```
ApplicationComponent (Base)
├── UI Components
│   ├── ButtonComponent
│   ├── InputComponent
│   ├── CardComponent
│   ├── BadgeComponent
│   └── AlertComponent
└── Domain Components
    └── RestaurantCardComponent
```

### Base Component

All components inherit from `ApplicationComponent`:

```ruby
class ApplicationComponent < ViewComponent::Base
  private
  
  def merge_classes(*class_lists)
    class_lists.compact.join(" ").strip
  end
  
  def variant_classes(base_classes, variant, variants_map)
    variant_class = variants_map[variant] || variants_map[:default] || ""
    merge_classes(base_classes, variant_class)
  end
end
```

## 🎯 Design Principles

### 1. Consistency
- Unified color palette
- Consistent spacing scale
- Standardized typography
- Predictable interaction patterns

### 2. Accessibility
- WCAG 2.1 AA compliance
- Keyboard navigation support
- Screen reader compatibility
- Sufficient color contrast

### 3. Responsiveness
- Mobile-first approach
- Flexible grid system
- Adaptive components
- Touch-friendly interactions

### 4. Performance
- Minimal CSS footprint
- Efficient component rendering
- Optimized asset delivery
- Fast loading times

## 🎨 Visual Foundation

### Color Palette

#### Primary Colors
```css
/* Blue (Primary) */
--blue-50: #eff6ff
--blue-100: #dbeafe
--blue-500: #3b82f6  /* Primary */
--blue-600: #2563eb  /* Primary Hover */
--blue-700: #1d4ed8  /* Primary Active */

/* Gray (Neutral) */
--gray-50: #f9fafb
--gray-100: #f3f4f6
--gray-300: #d1d5db
--gray-500: #6b7280
--gray-700: #374151
--gray-900: #111827
```

#### Semantic Colors
```css
/* Success (Green) */
--green-100: #dcfce7
--green-600: #16a34a
--green-800: #166534

/* Warning (Yellow) */
--yellow-100: #fef3c7
--yellow-600: #d97706
--yellow-800: #92400e

/* Danger (Red) */
--red-100: #fee2e2
--red-600: #dc2626
--red-800: #991b1b
```

### Typography

#### Font Stack
```css
font-family: ui-sans-serif, system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, "Noto Sans", sans-serif
```

#### Type Scale
```css
/* Headings */
.text-3xl { font-size: 1.875rem; line-height: 2.25rem; } /* 30px */
.text-2xl { font-size: 1.5rem; line-height: 2rem; }     /* 24px */
.text-xl  { font-size: 1.25rem; line-height: 1.75rem; } /* 20px */
.text-lg  { font-size: 1.125rem; line-height: 1.75rem; }/* 18px */

/* Body */
.text-base { font-size: 1rem; line-height: 1.5rem; }    /* 16px */
.text-sm   { font-size: 0.875rem; line-height: 1.25rem; } /* 14px */
.text-xs   { font-size: 0.75rem; line-height: 1rem; }   /* 12px */
```

#### Font Weights
```css
.font-normal   { font-weight: 400; }
.font-medium   { font-weight: 500; }
.font-semibold { font-weight: 600; }
.font-bold     { font-weight: 700; }
```

### Spacing Scale

```css
/* Tailwind spacing scale (rem) */
0.5 → 2px    4 → 16px    12 → 48px
1   → 4px    5 → 20px    16 → 64px
1.5 → 6px    6 → 24px    20 → 80px
2   → 8px    8 → 32px    24 → 96px
3   → 12px   10 → 40px   32 → 128px
```

### Border Radius

```css
.rounded-none { border-radius: 0px; }
.rounded-sm   { border-radius: 0.125rem; } /* 2px */
.rounded      { border-radius: 0.25rem; }  /* 4px */
.rounded-md   { border-radius: 0.375rem; } /* 6px */
.rounded-lg   { border-radius: 0.5rem; }   /* 8px */
.rounded-xl   { border-radius: 0.75rem; }  /* 12px */
.rounded-full { border-radius: 9999px; }
```

## 🧩 Component Library

### Button Component

The most versatile interactive element in the system.

#### Variants

```ruby
# Primary - Main call-to-action
ui_button(variant: :primary) { "Book Now" }
# → Blue background, white text

# Secondary - Secondary actions
ui_button(variant: :secondary) { "Cancel" }
# → White background, gray border, gray text

# Success - Positive actions
ui_button(variant: :success) { "Confirm" }
# → Green background, white text

# Danger - Destructive actions
ui_button(variant: :danger) { "Delete" }
# → Red background, white text

# Warning - Caution actions
ui_button(variant: :warning) { "Warning" }
# → Yellow background, white text

# Ghost - Subtle actions
ui_button(variant: :ghost) { "Skip" }
# → Transparent background, gray text

# Link - Text-only actions
ui_button(variant: :link) { "Learn More" }
# → No background, blue text, underline on hover
```

#### Sizes

```ruby
ui_button(size: :xs)  # Extra small - 20px height
ui_button(size: :sm)  # Small - 32px height
ui_button(size: :md)  # Medium - 36px height (default)
ui_button(size: :lg)  # Large - 40px height
ui_button(size: :xl)  # Extra large - 48px height
```

#### States & Props

```ruby
# Loading state
ui_button(loading: true) { "Processing..." }

# Disabled state
ui_button(disabled: true) { "Unavailable" }

# Full width
ui_button(full_width: true) { "Continue" }

# As link
ui_button(href: "/path") { "Navigate" }

# With confirmation
ui_button(confirm: "Are you sure?") { "Delete" }
```

#### Usage Examples

```erb
<!-- Primary CTA -->
<%= ui_button(variant: :primary, size: :lg, full_width: true) do %>
  Make Reservation
<% end %>

<!-- Secondary action -->
<%= ui_button(variant: :secondary, href: restaurant_path(@restaurant)) do %>
  View Details
<% end %>

<!-- Destructive action with confirmation -->
<%= ui_button(
  variant: :danger,
  size: :sm,
  method: :delete,
  confirm: "Are you sure you want to cancel this reservation?"
) do %>
  Cancel Reservation
<% end %>
```

### Input Component

Handles all form input types with consistent styling and validation states.

#### Basic Usage

```ruby
ui_input(
  label: "Email Address",
  type: :email,
  placeholder: "Enter your email",
  required: true
)
```

#### Input Types

```ruby
ui_input(type: :text)      # Text input (default)
ui_input(type: :email)     # Email input with validation
ui_input(type: :password)  # Password input
ui_input(type: :tel)       # Phone number input
ui_input(type: :url)       # URL input
ui_input(type: :number)    # Number input
ui_input(type: :date)      # Date picker
ui_input(type: :time)      # Time picker
```

#### Sizes

```ruby
ui_input(size: :sm)  # Small - compact form
ui_input(size: :md)  # Medium - default
ui_input(size: :lg)  # Large - prominent form
```

#### States

```ruby
# Error state
ui_input(
  label: "Email",
  error: "Email is required",
  value: params[:email]
)

# Disabled state
ui_input(
  label: "Username",
  disabled: true,
  value: current_user.username
)

# Read-only state
ui_input(
  label: "Confirmation Code",
  readonly: true,
  value: @reservation.confirmation_code
)
```

#### Help Text

```ruby
ui_input(
  label: "Phone Number",
  help_text: "We'll use this for reservation confirmations",
  placeholder: "+1 (555) 123-4567"
)
```

### Card Component

Container component for grouping related content.

#### Variants

```ruby
# Default - Standard card
ui_card { content }

# Elevated - Prominent shadow
ui_card(variant: :elevated) { content }

# Outlined - Border emphasis
ui_card(variant: :outlined) { content }
```

#### Padding Options

```ruby
ui_card(padding: :none)    # No internal padding
ui_card(padding: :sm)      # Small padding (16px)
ui_card(padding: :default) # Default padding (24px)
ui_card(padding: :lg)      # Large padding (32px)
```

#### Interactive Cards

```ruby
# Hover effects
ui_card(hover: true) { content }

# Clickable card
ui_card(hover: true, class: "cursor-pointer") do
  # Card content with click handler
end
```

### Badge Component

Small status indicators and labels.

#### Variants

```ruby
ui_badge(variant: :default)   # Gray
ui_badge(variant: :primary)   # Blue
ui_badge(variant: :success)   # Green
ui_badge(variant: :warning)   # Yellow
ui_badge(variant: :danger)    # Red
ui_badge(variant: :info)      # Indigo
ui_badge(variant: :secondary) # Light gray
```

#### Sizes

```ruby
ui_badge(size: :sm) { "Small" }   # Compact badge
ui_badge(size: :md) { "Medium" }  # Default size
ui_badge(size: :lg) { "Large" }   # Prominent badge
```

#### Shape

```ruby
ui_badge(rounded: true)  { "Pill shaped" }  # Default
ui_badge(rounded: false) { "Square corners" }
```

#### Usage Examples

```erb
<!-- Status indicators -->
<%= ui_badge(variant: :success) do %>
  <span class="w-2 h-2 bg-current rounded-full mr-1"></span>
  Open Now
<% end %>

<!-- Category labels -->
<%= ui_badge(variant: :primary, size: :sm) { "Italian" } %>
<%= ui_badge(variant: :success, size: :sm) { "Halal" } %>

<!-- Count indicators -->
<%= ui_badge(variant: :secondary) { @notifications.count } %>
```

### Alert Component

System messages and notifications.

#### Variants

```ruby
ui_alert(variant: :info)    # Blue - Informational
ui_alert(variant: :success) # Green - Success messages
ui_alert(variant: :warning) # Yellow - Warnings
ui_alert(variant: :danger)  # Red - Errors
```

#### With Title

```ruby
ui_alert(variant: :success, title: "Reservation Confirmed") do
  Your table has been reserved for tonight at 7:00 PM.
end
```

#### Dismissible

```ruby
ui_alert(variant: :info, dismissible: true) do
  This is a dismissible alert message.
end
```

#### Usage in Flash Messages

```ruby
# Automatic flash message styling
flash[:success] = "Reservation created successfully!"
flash[:error] = "Please fix the errors below."
flash[:warning] = "Your session will expire soon."

# Renders as appropriate alert variants
```

## 🏢 Domain Components

### Restaurant Card Component

Specialized component for displaying restaurant information.

#### Basic Usage

```erb
<%= restaurant_card(
  restaurant,
  show_favorite: user_signed_in?,
  current_user: current_user
) %>
```

#### Features

- **Restaurant image** with fallback placeholder
- **Rating display** with star visualization
- **Status badges** (open/closed)
- **Facility tags** (WiFi, parking, etc.)
- **Dietary tags** (halal, vegan, etc.)
- **Favorite button** (when authenticated)
- **Pricing information** with symbols
- **Capacity and minimum order** display

#### Responsive Behavior

- **Mobile**: Single column, stacked layout
- **Tablet**: Two columns
- **Desktop**: Three columns with hover effects

## 📱 Responsive Design

### Breakpoints

```css
/* Tailwind CSS breakpoints */
sm: 640px   /* Small devices */
md: 768px   /* Medium devices */
lg: 1024px  /* Large devices */
xl: 1280px  /* Extra large devices */
2xl: 1536px /* 2X large devices */
```

### Mobile-First Approach

```erb
<!-- Default: mobile styles -->
<div class="p-4 text-sm">
  <!-- Small padding, small text on mobile -->
</div>

<!-- md: tablet and up -->
<div class="p-4 md:p-6 text-sm md:text-base">
  <!-- Larger padding and text on tablet+ -->
</div>

<!-- lg: desktop and up -->
<div class="p-4 md:p-6 lg:p-8 text-sm md:text-base lg:text-lg">
  <!-- Even larger on desktop -->
</div>
```

### Component Responsiveness

Components automatically adapt to screen sizes:

```erb
<!-- Button: full width on mobile, auto on desktop -->
<%= ui_button(
  variant: :primary,
  class: "w-full md:w-auto"
) { "Submit" } %>

<!-- Card: different padding per breakpoint -->
<%= ui_card(
  padding: :sm,
  class: "md:p-6 lg:p-8"
) { content } %>
```

## ♿ Accessibility

### Keyboard Navigation

All interactive components support keyboard navigation:

- **Tab**: Navigate between focusable elements
- **Enter/Space**: Activate buttons and links
- **Escape**: Close modals and dropdowns
- **Arrow keys**: Navigate within component groups

### Screen Reader Support

```erb
<!-- Semantic HTML -->
<button type="button" aria-label="Add to favorites">
  <svg aria-hidden="true">...</svg>
</button>

<!-- Descriptive labels -->
<%= ui_input(
  label: "Email Address",
  'aria-describedby': "email-help",
  required: true
) %>
<p id="email-help">We'll never share your email</p>

<!-- Status announcements -->
<div role="status" aria-live="polite">
  <%= flash[:success] %>
</div>
```

### Color Contrast

All color combinations meet WCAG 2.1 AA standards:

- **Normal text**: 4.5:1 contrast ratio minimum
- **Large text**: 3:1 contrast ratio minimum
- **Interactive elements**: Clear focus indicators

### Focus Management

```css
/* Custom focus styles */
.focus\:ring-2:focus {
  outline: 2px solid transparent;
  outline-offset: 2px;
  box-shadow: 0 0 0 2px var(--ring-color);
}
```

## 🎭 Animation & Transitions

### Micro-interactions

```css
/* Hover transitions */
.transition-colors {
  transition: color 150ms ease-in-out,
              background-color 150ms ease-in-out,
              border-color 150ms ease-in-out;
}

/* Transform transitions */
.transition-transform {
  transition: transform 150ms ease-in-out;
}

/* Shadow transitions */
.transition-shadow {
  transition: box-shadow 150ms ease-in-out;
}
```

### Loading States

```erb
<!-- Button loading state -->
<%= ui_button(loading: true) do %>
  Processing...
<% end %>
<!-- Shows spinner animation -->

<!-- Skeleton loading -->
<div class="animate-pulse">
  <div class="h-4 bg-gray-200 rounded w-3/4 mb-2"></div>
  <div class="h-4 bg-gray-200 rounded w-1/2"></div>
</div>
```

## 🔧 Customization

### Extending Components

```ruby
# Create custom component
class CustomButtonComponent < Ui::ButtonComponent
  private
  
  def base_classes
    # Override or extend base classes
    super + " custom-button-class"
  end
end
```

### Theme Customization

```css
/* Custom CSS variables */
:root {
  --primary-color: #your-brand-color;
  --secondary-color: #your-secondary-color;
}

/* Override Tailwind utilities */
.btn-brand {
  @apply bg-blue-600 hover:bg-blue-700 text-white;
  background-color: var(--primary-color);
}
```

### Component Variants

```ruby
# Add new button variant
VARIANTS = {
  # ... existing variants
  brand: "bg-brand-600 hover:bg-brand-700 text-white"
}.freeze
```

## 📋 Usage Guidelines

### Do's

✅ **Use semantic HTML** - Choose appropriate HTML elements  
✅ **Follow naming conventions** - Use descriptive component names  
✅ **Test accessibility** - Verify keyboard and screen reader support  
✅ **Maintain consistency** - Use existing components before creating new ones  
✅ **Document changes** - Update this guide when adding components  

### Don'ts

❌ **Don't bypass the system** - Avoid inline styles or custom CSS  
❌ **Don't create one-off components** - Ensure reusability  
❌ **Don't ignore responsive design** - Test on multiple screen sizes  
❌ **Don't forget accessibility** - Always include proper ARIA labels  
❌ **Don't hardcode colors** - Use the defined color palette  

## 🚀 Performance

### Bundle Size

The design system is optimized for minimal CSS output:

- **Tailwind CSS purging** removes unused styles
- **Component-based architecture** enables code splitting
- **Minimal JavaScript** for interactive components

### Rendering Performance

- **ViewComponent caching** for expensive renders
- **Efficient DOM structure** with minimal nesting
- **CSS-only animations** where possible

## 📚 Resources

### Tools & References

- **Tailwind CSS Documentation**: https://tailwindcss.com/docs
- **ViewComponent Guide**: https://viewcomponent.org/
- **WCAG Guidelines**: https://www.w3.org/WAI/WCAG21/quickref/
- **Color Contrast Checker**: https://webaim.org/resources/contrastchecker/

### Design Inspiration

- **Material Design**: Google's design system
- **Human Interface Guidelines**: Apple's design principles
- **Ant Design**: Enterprise-class UI design language
- **Chakra UI**: Modular and accessible component library

This design system provides a solid foundation for building consistent, accessible, and maintainable user interfaces. Regular updates and community feedback help ensure it continues to meet the needs of the development team and end users.
