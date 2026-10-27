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

## Current prototype rules and limits

| Area | Current implementation | Required validation before stronger claims |
|---|---|---|
| Exercise selection | Selects one available movement from six full-body movement categories if equipment matches | Audit contraindications, exercise variants, balance, workload and suitability by experience |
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
