# UI State Patterns

> Last updated: {{DATE}}
> Approved by: UI/UX Designer

## Standard States

Every view MUST handle these states:

### Empty
- Visual: icon + descriptive message + primary action button
- Example: "No items yet" + "Create first item"

### Loading
- Visual: skeleton placeholder or centered spinner
- Show immediately, no artificial delay
- Match layout of filled state (prevent layout shift)

### Error
- Visual: alert banner (red/warning) + error message + retry button
- Never show raw error text or stack traces
- Offer actionable next step (retry, go back, contact support)

### Filled
- Normal view with data
- This is the default design — other states derive from it

## Changelog
- {{DATE}}: Initial version
