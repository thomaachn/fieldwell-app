# Scientific review register — Fieldwell

This file separates scientific intent from what the current prototype has actually implemented. The app is a wellness log and rule-based starter, not a validated medical/clinical decision system.

## Reference set to verify during scientific review

Use current editions and confirm the precise advice, population and limitations before encoding a numerical rule.

- **Resistance training:** American College of Sports Medicine, *Progression Models in Resistance Training for Healthy Adults*, *Medicine & Science in Sports & Exercise* (2009; 41(3):687–708; DOI: 10.1249/MSS.0b013e3181915670). Use it as a review starting point, not evidence that every simplified set/rep choice in this prototype is individually optimal.
- **General physical activity:** World Health Organization, *WHO Guidelines on Physical Activity and Sedentary Behaviour* (2020).
- **Indian dietary context:** ICMR–National Institute of Nutrition, *Dietary Guidelines for Indians* (2024), with applicability checked to the user's situation.
- **Indian food composition:** Longvah et al., *Indian Food Composition Tables* (2017). The current in-app catalogue is **not** an import of that table.
- **Packaged foods:** the actual declared label for the specific brand/serving should override generic catalogue estimates.
- **Hydration:** avoid universal prescriptions. Guidance needs to distinguish ordinary daily fluid intake, prolonged exercise, heat exposure, electrolyte losses and medical fluid restrictions.

## Active review focus for this pass

- Keep user-entered water targets clearly framed as personal tracking choices rather than universal prescriptions.
- Label starter nutrition values as approximate references and avoid implying that missing nutrient values are zero.
- Keep exercise, food and hydration guidance explicitly separate from medical advice and user-specific clinical restrictions.

## Deeper evidence audit: exercise and hydration rules

### Exercise prescription and progression

The app currently generates a deterministic workout plan from equipment + goal + experience rather than a validated adaptive progression model. That is acceptable as a transparent starter template, but it should be described as a rule-based exercise selection tool, not as a fully evidence-audited training prescription.

Evidence basis to review before stronger coaching claims:
- ACSM: "Progression Models in Resistance Training for Healthy Adults" (Medicine & Science in Sports & Exercise, 2009; DOI: 10.1249/MSS.0b013e3181915670). This paper frames progression around load, volume, exercise selection, technique and recovery; it does not support a fixed, app-generated plan as a universal optimum for every adult.
- WHO: "Guidelines on Physical Activity and Sedentary Behaviour" (2020) provides broad population-level recommendations on activity volume and sedentary time, but not individualized program design for a specific user.

Current app behaviour that is broadly consistent with the evidence framing:
- the plan is equipment-aware and easy to inspect
- the user is expected to track actual worked sets/reps/loads
- progression is deliberately not automatic and the app warns against forced progression

Current gaps that need explicit documentation before making stronger claims:
- no RIR/effort check or weekly volume review
- no fatigue/recovery logic across sessions
- no individualized adjustment for pain, injury, previous training history, or medical restrictions
- no periodized volume-load progression rules to keep the build aligned with evidence-based resistance progression

Conclusion: the current exercise logic is best classified as a general-purpose starter template. It is not yet a validated coaching system and should not be marketed as one.

### Hydration and fluid goals

The app presents water tracking as a personal log and uses a user-entered target rather than a universal prescription. This is directionally consistent with a cautious, non-prescriptive hydration model.

Evidence basis to review before stronger claims:
- ACSM Position Stand: "Exercise and Fluid Replacement" (Medicine & Science in Sports & Exercise, 2007; DOI: 10.1249/mss.0b013e31802ca597)
- WHO physical activity guidance (2020) on health benefit estimates and safe activity, with hydration needs interpreted in context rather than as a uniform number for all users

Current app behaviour that is consistent with the evidence framing:
- water is tracked as plain drinking water only
- other beverages and water in food are intentionally excluded from this tracker
- the UI emphasizes that the target is user-chosen and not a medical recommendation
- the app warns against forcing fluids and flags medical restrictions or fluid restrictions

Current gaps to document clearly:
- exercise heat exposure, prolonged exercise, and high sweat rates can require different hydration needs
- medical fluid restrictions, kidney disease, heart failure or other clinical constraints can make a generic target unsafe
- reminder timing is best-effort only while the app is open and cannot be relied upon as a clinically safe hydration manager

Conclusion: the current hydration logic is a reasonable personal tracking feature, not a medical hydration algorithm. It should remain explicitly framed as a user-controlled log with safety caveats.

## Current prototype rules and limits

| Area | Current implementation | Required validation before stronger claims |
|---|---|---|
| Exercise selection and visuals | Full-body template selects available movements across movement categories; optional six-day PPL schedule gives A/B days different muscle emphasis and selects equipment-matched variations; missed sessions can follow the weekday plan or the next uncompleted rotation item; offline vector cues show approximate start/finish poses; Sunday remains rest | Audit contraindications, exercise variants, balance, workload and suitability by experience; ensure illustrations match movement/equipment variants; schedule does not adapt to recovery or logged performance |
| Sets/reps/rest | Simple goal/experience templates; rest intervals are generic suggestions | Compare all ranges against current exercise-science guidance; clarify effort/RIR and session-volume limitations |
| Progression | User records actual sets, reps and loads; no automatic load increase | Add a validated progression rule and multi-session regression tests before recommending changes |
| Nutrient values | Small starter catalogue; generic values, basis shown per food | Replace/verify per food, source version, preparation, unit, energy calculation and missing-data handling |
| Food assessment | Shows portion-scaled nutrients and contextual prompts, not a single “healthy/bad” score | Validate thresholds and language; avoid treatment advice and account for whole diet/personal conditions |
| Product labels | User types values; application reports only entered values | Test rounding, serving conversion, legal label definitions and incomplete labels |
| Hydration | Records actual drinks; target is user-entered | Validate guidance separately for general activity, heat, prolonged exercise and special populations; no fluid target for medical cases |
| User restrictions | Stores user-entered notes; not yet a fully enforced allergen/contraindication engine | Convert allergies, ingredients and health constraints into explicit blocking filters and automated tests |

## Acceptance criteria for a scientifically credible next release

1. Each numerical recommendation has a source/version, intended population, assumptions and a testable implementation rule.
2. The app distinguishes user-entered data, reference data, estimates and unknown values.
3. Unknown nutrient values never silently become zero and never receive made-up scores.
4. Food is assessed in serving and dietary-pattern context; added sugar is never inferred from total sugar.
5. Exercise progression is conservative and based on logged performance, reported effort and appropriate technique; no forced progression.
6. Allergies, pain, injuries, medical nutrition needs and prescribed fluid restrictions have explicit safety handling.
7. Unit tests cover nutrient calculations, portion conversion, food/recipe totals, stock reconciliation, workout selection, data import/export and dates/time zones.
8. The research register is reviewed by qualified exercise/nutrition expertise before marketing the system as a scientifically validated coach.
