# Component Structure

This directory follows a standard React component organization pattern.

## Directory Structure

```
components/
├── common/           # Reusable UI components
│   ├── Button/
│   ├── Card/
│   ├── Input/
│   └── index.ts     # Barrel export for easy imports
├── layout/          # Layout components
│   ├── DashboardLayout.tsx
│   ├── Navigation.tsx
│   └── Sidebar.tsx
└── features/        # Feature-specific components
    ├── auth/
    ├── customers/
    └── scheduling/
```

## Guidelines

### Common Components (`common/`)
- **Purpose**: Reusable UI components used across multiple features
- **Examples**: Button, Input, Card, Modal, Dropdown
- **Structure**: Each component in its own folder with:
  - `ComponentName.tsx` - Main component file
  - `index.tsx` - Barrel export
  - `ComponentName.test.tsx` - Tests (optional)
  - `ComponentName.stories.tsx` - Storybook stories (optional)

**Usage:**
```tsx
// Import from barrel export
import { Button, Card, Input } from '~/components/common'

// Or import directly
import { Button } from '~/components/common/Button'
```

### Layout Components (`layout/`)
- **Purpose**: Components that define page layouts and navigation
- **Examples**: DashboardLayout, Navigation, Sidebar, Footer
- **When to use**: Components that wrap pages or provide structural layout

**Usage:**
```tsx
import { DashboardLayout } from '~/components/layout/DashboardLayout'
```

### Feature Components (`features/`)
- **Purpose**: Components specific to a feature/domain
- **Examples**: CustomerForm, ScheduleCalendar, TeamMemberCard
- **Structure**: Organized by feature domain
- **When to use**: Components that are only used within a specific feature

**Usage:**
```tsx
import { CustomerForm } from '~/components/features/customers/CustomerForm'
```

## Best Practices

### When to Create a Common Component
✅ **DO** create a common component when:
- The component is used in 2+ different features
- The component is a generic UI element (button, input, modal)
- The component has no business logic tied to a specific feature

❌ **DON'T** create a common component when:
- It's only used in one feature (keep it in features/)
- It has feature-specific business logic
- It's tightly coupled to a specific domain

### Component Design Principles
1. **Single Responsibility**: Each component should do one thing well
2. **Composability**: Components should be easy to compose together
3. **Flexibility**: Use props for customization, not hardcoded values
4. **Accessibility**: Always consider keyboard navigation and screen readers
5. **TypeScript**: Always type your props and use proper interfaces

### Example: Creating a New Common Component

```tsx
// components/common/Badge/Badge.tsx
import { ReactNode } from 'react'

interface BadgeProps {
  variant?: 'primary' | 'secondary' | 'accent' | 'success' | 'error'
  size?: 'sm' | 'md' | 'lg'
  children: ReactNode
  className?: string
}

export function Badge({ 
  variant = 'primary', 
  size = 'md', 
  children, 
  className = '' 
}: BadgeProps) {
  const variantClasses = {
    primary: 'badge-primary',
    secondary: 'badge-secondary',
    accent: 'badge-accent',
    success: 'badge-success',
    error: 'badge-error',
  }

  const sizeClasses = {
    sm: 'badge-sm',
    md: 'badge-md',
    lg: 'badge-lg',
  }

  return (
    <span className={`badge ${variantClasses[variant]} ${sizeClasses[size]} ${className}`}>
      {children}
    </span>
  )
}
```

```tsx
// components/common/Badge/index.tsx
export { Badge } from './Badge'
```

```tsx
// components/common/index.ts
export { Badge } from './Badge'
export { Button } from './Button'
export { Card } from './Card'
export { Input } from './Input'
```

### Naming Conventions
- **PascalCase** for component files and folders
- **camelCase** for utility functions
- **UPPER_SNAKE_CASE** for constants
- Descriptive names that indicate purpose (e.g., `SubmitButton` not `Button1`)

## Available Common Components

### Button
Reusable button component with variants and loading state.

```tsx
<Button variant="accent" size="lg" loading={isLoading}>
  Submit
</Button>
```

### Card
Container component with optional title and actions.

```tsx
<Card title="User Profile" actions={<Button>Edit</Button>}>
  <p>Card content here</p>
</Card>
```

### Input
Form input with label, error, and helper text support.

```tsx
<Input
  label="Email"
  type="email"
  error={errors.email}
  helperText="We'll never share your email"
/>
```

## Migration Guide

When refactoring existing components:
1. Identify reusable patterns
2. Extract to `common/` if used in multiple places
3. Update imports across the codebase
4. Add proper TypeScript types
5. Document usage examples
