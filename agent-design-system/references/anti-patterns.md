# Anti-patterns vs correct output

Golden-set examples. Every hallucinated case must be rejected. Every correct case must pass the verification gate.

---

## 1. Destructive confirmation (original)

### Hallucinated (never produce this)

```jsx
<div style={{
  padding: '20px',
  border: '1px solid red',
  backgroundColor: '#FF0000'
}}>
  <p style={{ color: '#FF0000', fontSize: '18px' }}>Delete this?</p>
  <button style={{ background: '#00FF00' }}>OK</button>
  <button>Cancel</button>
</div>
```

Problems:
- Inline styles
- Colors that do not exist in design.md
- Arbitrary padding and fontSize
- No design-system components
- Semantic mismatch (green for delete)

### Correct (required shape)

```jsx
<Modal title="Confirm Delete" size="md">
  <Alert type="warning" title="Are you sure?">
    This action cannot be undone.
  </Alert>
  <Button variant="danger">Delete</Button>
  <Button variant="secondary">Cancel</Button>
</Modal>
```

Why correct:
- Only components listed in design.md
- Only token values and allowed variants
- Follows rules.md (danger for destructive, secondary for cancel)
- No inline styles
- No invented values

---

## 2. Signup form

### Hallucinated (never produce this)

```jsx
<form style={{ padding: '22px', background: '#fafafa' }}>
  <h2 style={{ fontSize: '28px', color: '#333' }}>Sign Up</h2>
  <input type="email" style={{ marginBottom: '12px', border: '1px solid #ccc' }} placeholder="Email" />
  <input type="password" style={{ marginBottom: '12px' }} placeholder="Password" />
  <button style={{ backgroundColor: '#007AFF', color: 'white', padding: '10px 18px' }}>Create Account</button>
  <button style={{ marginLeft: '8px' }}>Cancel</button>
</form>
```

Problems:
- Inline styles and arbitrary px values
- Hard-coded colors and font sizes
- Native HTML elements instead of design-system components
- Two visual primary-looking actions without clear hierarchy

### Correct (required shape)

```jsx
<Card padding="md" elevation={1}>
  <Input type="email" label="Email" placeholder="you@example.com" />
  <Input type="password" label="Password" placeholder="••••••••" />
  <Button variant="primary" fullWidth>Create Account</Button>
  <Button variant="secondary" fullWidth>Cancel</Button>
</Card>
```

Why correct:
- Uses only Card, Input, Button from design.md
- Spacing comes from Card padding token
- Exactly one primary button
- No inline styles or invented values

---

## 3. Multiple primary buttons (rule violation)

### Hallucinated (never produce this)

```jsx
<div>
  <Button variant="primary">Save</Button>
  <Button variant="primary">Publish</Button>
  <Button variant="primary">Preview</Button>
</div>
```

Problems:
- Violates “ONE primary per screen maximum”
- No clear main action
- Agent invented a layout with three competing primaries

### Correct (required shape)

```jsx
<div>
  <Button variant="primary">Publish</Button>
  <Button variant="secondary">Save draft</Button>
  <Button variant="outline">Preview</Button>
</div>
```

Why correct:
- Exactly one primary (the main action)
- Secondary and outline used for supporting actions
- Follows Button rules in rules.md

---

## 4. Error state on input

### Hallucinated (never produce this)

```jsx
<div style={{ marginBottom: '15px' }}>
  <label style={{ color: 'red' }}>Email</label>
  <input 
    type="email" 
    style={{ borderColor: 'red', borderWidth: '2px' }} 
    value="bad@" 
  />
  <span style={{ color: '#ff0000', fontSize: '13px' }}>Invalid email</span>
</div>
```

Problems:
- Inline styles and custom red
- Arbitrary font size and margin
- Native elements + manual error styling instead of component props

### Correct (required shape)

```jsx
<Input 
  type="email" 
  label="Email" 
  error={true} 
  placeholder="you@example.com" 
/>
```

Why correct:
- Uses the `error` boolean prop defined in design.md
- Component itself is responsible for visual error state
- No custom colors or spacing

---

## 5. Card with mixed content and arbitrary spacing

### Hallucinated (never produce this)

```jsx
<div style={{ 
  padding: '18px 22px', 
  boxShadow: '0 4px 12px rgba(0,0,0,0.15)', 
  borderRadius: '10px',
  background: '#fff'
}}>
  <h3 style={{ margin: '0 0 14px 0', fontSize: '19px' }}>Settings</h3>
  <p style={{ marginBottom: '11px', color: '#666' }}>Update your preferences</p>
  <button style={{ background: '#5E5CE6' }}>Save changes</button>
</div>
```

Problems:
- Arbitrary padding, radius, shadow, font sizes
- Hard-coded colors
- No design-system Card or Button

### Correct (required shape)

```jsx
<Card padding="md" elevation={2} radius="md">
  <h3>Settings</h3>
  <p>Update your preferences</p>
  <Button variant="primary">Save changes</Button>
</Card>
```

Why correct:
- Card provides elevation, padding and radius from tokens
- Button uses allowed variant
- No inline styles

---

## 6. Warning alert with wrong variant + unknown component

### Hallucinated (never produce this)

```jsx
<div className="my-custom-banner" style={{ background: 'orange', padding: '16px' }}>
  <WarningIcon />
  <span>Your trial ends in 3 days</span>
  <a href="#" style={{ color: 'blue' }}>Upgrade now</a>
</div>
```

Problems:
- Unknown component (`WarningIcon`) and custom class
- Inline styles and non-token colors
- Link instead of design-system Button or proper action

### Correct (required shape)

```jsx
<Alert type="warning" title="Trial ending soon">
  Your trial ends in 3 days.
  <Button variant="secondary" size="sm">Upgrade now</Button>
</Alert>
```

Why correct:
- Alert type="warning" is listed in design.md
- Nested Button uses only allowed props
- No unknown components or custom styles

---

## 7. Badge misuse + invented size

### Hallucinated (never produce this)

```jsx
<span style={{ 
  background: '#34C759', 
  color: 'white', 
  padding: '2px 8px', 
  borderRadius: '4px',
  fontSize: '11px'
}}>
  Active
</span>
```

Problems:
- Manual badge recreation with arbitrary values
- Invented size not present in design.md

### Correct (required shape)

```jsx
<Badge variant="success" size="sm">Active</Badge>
```

Why correct:
- Exact component + allowed variant and size from design.md
- Zero custom styling

---

## Verification checklist (apply to every example)

Before accepting any UI output:
- [ ] Zero inline styles / style attributes
- [ ] Every color, spacing, radius, font value exists in design.md
- [ ] Every component and prop value is listed in design.md
- [ ] rules.md constraints respected (especially ONE primary max and danger-only-for-destructive)
- [ ] No unknown components or invented prop values
