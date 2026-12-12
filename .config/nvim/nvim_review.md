## Other tweaks to consider

- `lualine.lua` is a substantial custom statusline with hard-coded colors.
  Simplifying it and using `theme = "auto"` would reduce maintenance and follow
  Nightfox automatically.

## Suggested order

1. Keep the confirmed timeout, scrolloff, and portable undo-path changes.
2. Decide whether diagnostic inline text and floats suit your workflow.
3. Consolidate overlapping text objects and surround plugins.
4. Choose whether Oil or Snacks explorer is your primary browser.
5. Reconsider Undotree/Fidget only if Snacks or native behavior covers your needs.
6. Simplify the statusline or plugin loading only if maintenance/startup warrants it.
