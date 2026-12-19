# NutriCare: Explainable Multi-Task AI for Child Malnutrition Screening

BSSE Final Year Project (Institute of Computing, Kohat University of Science & Technology) — Mid-Term Defense (22 December 2026).

NutriCare is a mobile screening concept designed to jointly estimate **stunting**, **wasting**, and **underweight** risk for children under five using relationship-aware Multi-Task Learning (MTL) and Explainable AI (SHAP / LIME), paired with an offline-first Flutter interface and local SQLite persistence.

## Team Members (BSSE 7th, KUST)
| Reg No | Name | Email |
| :--- | :--- | :--- |
| SE120232046 | Mujahid Hussain | mujahidhussainhm1234@gmail.com |
| SE120232041 | Muhammad Talha | muhammad885talha@gmail.com |
| SE120232029 | Muhammad Abdullah Haroon | soulabdullah2@gmail.com |

## Core Pillars & Leakage Prevention
- **Relationship-Aware MTL:** Models shared vs. divergent task relationships across stunting, wasting, and underweight so positively correlated tasks share features while weak/negative pairs are gated.
- **Explainable AI (XAI):** Surfaces factor-level drivers (e.g., maternal education, water source, sanitation, birth order, dietary diversity) via SHAP and LIME.
- **Strict Leakage Guardrails:** Excludes raw anthropometric Z-score shortcuts from predictive features during training and inference.
- **Datasets (Research Scope):** PDHS 2017–18 (baseline), MICS 2019 (retraining/adaptation), and NNS 2018 (validation) — raw datasets and model weights are kept out of Git.

## Repository Structure
- `nutricare/` — Flutter frontend application (`lib/main.dart`, `pubspec.yaml`, platform folders)
- `ml/` — *(Planned / In Progress)* Preprocessing, leakage checks, baseline & MTL experiments
- `docs/` — *(Planned / In Progress)* Architecture diagrams, mid-term report & slides references

## Mid-Term Progress Snapshot (as of Dec 2026)
| Area | Status | Notes |
| :--- | :--- | :--- |
| Flutter UI (`nutricare/`) | In Progress | Core screens & layout pushed on feature branch |
| SQLite Persistence (`sqflite`) | Pending / Wiring | Local screening history & restart persistence |
| MTL + XAI Inference Hookup | Pending | Baseline/exported model integration & live demo verification |
| Mid-Term Report & Slides | In Progress | Hard copy (≤ 18% similarity, supervisor-signed) + PDF/PPTX |

## Running the Flutter App Locally
```bash
cd nutricare
flutter pub get
flutter run
