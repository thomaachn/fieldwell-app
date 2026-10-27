# Fieldwell MVP test checklist

Tested in a simulated mobile browser viewport (390 × 844) with local browser storage mocked for the test run. App code has no external runtime dependencies.

- [x] Dashboard renders.
- [x] Profile opens, saves, and restores after the workout dialog.
- [x] Workout generation produces a plan with compatible selected equipment.
- [x] Workout session accepts sets, reps and completion flags; completed session enters history.
- [x] Pantry accepts known ingredients and custom ingredients.
- [x] Basic configured-allergen keyword can block matching starter recipes.
- [x] Recipe produces a missing-ingredient checklist.
- [x] Shopping checklist can be approved and items marked purchased into local inventory.
- [x] Catalogue food assessment produces nutrient and contextual output.
- [x] Manual package-label assessment produces contextual output.
- [x] Water quick-add and user-entered target work.
- [x] Weight log and progress view work.
- [x] No page or console errors in the simulated interaction flow.
- [x] `node --check app.js` passes.

Still requires testing on a real iPhone / Safari via HTTPS: Home Screen installation, service-worker caching, offline launch, Safari storage retention, restore after deployment update, screen-reader use, and reminder behaviour. A desktop simulated test does not prove these iOS-specific behaviours.
