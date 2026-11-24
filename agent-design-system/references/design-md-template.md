# design.md template

Copy this structure and replace every value with the real tokens and components of the target project. Be exhaustive.

```markdown
## Design System Tokens

### Colors
- primary: #007AFF
- secondary: #5E5CE6
- danger: #FF3B30
- success: #34C759
- warning: #FF9500
- background: #FFFFFF
- surface: #F2F2F7
- text-primary: #000000
- text-secondary: #8E8E93

### Spacing
- xs: 4px
- sm: 8px
- md: 16px
- lg: 24px
- xl: 32px
- 2xl: 48px

### Typography
- heading-1: 32px 700
- heading-2: 24px 700
- heading-3: 20px 600
- body: 16px 400
- body-sm: 14px 400
- caption: 12px 400

### Radii
- none: 0
- sm: 4px
- md: 8px
- lg: 12px
- full: 9999px

## Components Available

### Button
- variant: "primary" | "secondary" | "outline" | "danger" | "ghost"
- size: "sm" | "md" | "lg"
- disabled: boolean
- loading: boolean
- fullWidth: boolean

### Input
- type: "text" | "email" | "password" | "number" | "tel"
- error: boolean
- placeholder: string
- disabled: boolean
- label: string

### Textarea
- error: boolean
- placeholder: string
- rows: number

### Card
- elevation: 0 | 1 | 2 | 3
- padding: "sm" | "md" | "lg"
- radius: "sm" | "md" | "lg"

### Modal
- title: string
- size: "sm" | "md" | "lg"
- onClose: function

### Alert
- type: "info" | "success" | "warning" | "danger"
- title: string
- description: string

### Badge
- variant: "primary" | "secondary" | "success" | "danger"
- size: "sm" | "md"

(Extend with every component that actually exists in the project. List exact prop names and allowed values only.)
```
