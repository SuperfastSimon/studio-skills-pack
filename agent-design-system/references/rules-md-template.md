# rules.md template

Copy and adapt to the project. Keep the Forbidden section strict.

```markdown
# Button rules
- primary → ONLY main action (submit confirm send save)
- secondary → alternative or cancel action
- outline / ghost → tertiary low-emphasis actions
- danger → destructive actions only (delete remove revoke)
- Maximum ONE primary button per screen or modal

# Input / form rules
- Always set error={true} when validation fails
- Pair every Input with a visible label or accessible placeholder
- Never style Input with custom colors borders or padding

# Spacing rules
- Between major blocks or sections: md (16px) or lg (24px)
- Inside a component or form group: sm (8px)
- Never write raw pixel values (12px 20px 18px etc.)
- Prefer the spacing tokens listed in design.md

# Layout patterns
## Simple form inside Card
Card padding="md"
  Input type="email" ...
  Input type="password" ...
  Button variant="primary" ...

## Confirmation / destructive modal
Modal title="..." size="md"
  Alert type="warning" ...
  Button variant="danger" ...
  Button variant="secondary" ...

# Forbidden (never do these)
- Inline styles of any kind (style={{ }} or style="...")
- Custom hex colors or rgb values not listed in design.md
- Arbitrary margin padding width height values outside tokens
- Components that do not appear in design.md
- More than one primary button in the same view
- Using danger variant for non-destructive actions
- inventing new prop values (e.g. size="xl" when only sm md lg exist)
```
