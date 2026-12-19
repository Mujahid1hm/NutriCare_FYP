![NutriCare](docs/assets/banner.svg)

# NutriCare

**Explainable Multi-Task AI for Child Malnutrition Screening**

BSSE Final Year Project, Institute of Computing, Kohat University of Science & Technology.
Mid-Term Defense: 22 December 2026.

NutriCare is a mobile screening concept that estimates the risk of **stunting**, **wasting** and **underweight** in children under five, all at once. It uses relationship-aware Multi-Task Learning (MTL), explains each result with SHAP and LIME, and runs in an offline-first Flutter app that stores screening history locally in SQLite.

---

## Why one model for three conditions?

The three conditions are related but not identical. A child can have one, two or all three. Training three separate models ignores that overlap. NutriCare trains one model where tasks that move together share features, and tasks that do not are kept apart by gates.

![Relationship-aware MTL](docs/assets/mtl-gating.svg)

## Core pillars

**Relationship-aware MTL.** Positively correlated tasks share features. Weak or negative pairs are gated so they do not interfere with each other.

**Explainable AI.** Each prediction comes with the factors behind it (maternal education, water source, sanitation, birth order, dietary diversity) using SHAP and LIME, so a health worker can see why a child was flagged.

**Strict leakage guardrails.** Raw anthropometric Z-scores are left out of the features in both training and inference. The targets come from those Z-scores, so using them would be cheating.

![Leakage guardrail](docs/assets/leakage-guardrail.svg)

## How the app works

![Screening flow](docs/assets/architecture.svg)

Dashed boxes are parts that are still being built or wired.

## Datasets

![Datasets](docs/assets/datasets.svg)

| Dataset | Role |
|---|---|
| PDHS 2017-18 | Baseline |
| MICS 2019 | Retraining / adaptation |
| NNS 2018 | Validation |

Raw datasets and model weights are kept out of Git.

## Where we are (December 2026)

![Mid-term status](docs/assets/progress.svg)

| Area | Status | Notes |
|---|---|---|
| Flutter UI (`nutricare/`) | In progress | Core screens and layout pushed on a feature branch |
| SQLite persistence (`sqflite`) | Pending / wiring | Local screening history and persistence across restarts |
| MTL + XAI inference hookup | Pending | Baseline / exported model integration and live demo check |
| Mid-term report and slides | In progress | Hard copy (max 18% similarity, supervisor-signed) plus PDF and PPTX |

## Repository layout

```
nutricare/   Flutter app (lib/main.dart, pubspec.yaml, platform folders)
ml/          Preprocessing, leakage checks, baseline and MTL experiments (planned / in progress)
docs/        Diagrams, mid-term report and slides references (planned / in progress)
```

## Run the app locally

```bash
cd nutricare
flutter pub get
flutter run
```

You need the Flutter SDK and a connected device or emulator. `flutter doctor` will tell you if something is missing.

## Team

BSSE 7th Semester, KUST

| Reg No | Name | Email |
|---|---|---|
| SE120232046 | Mujahid Hussain | mujahidhussainhm1234@gmail.com |
| SE120232041 | Muhammad Talha | muhammad885talha@gmail.com |
| SE120232029 | Muhammad Abdullah Haroon | soulabdullah2@gmail.com |

## Note

NutriCare is an academic prototype for screening research. It is not a diagnostic tool and does not replace assessment by a health professional.
