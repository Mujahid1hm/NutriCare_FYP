<div align="center">

# NutriCare

### Explainable Multi-Task AI for Child Malnutrition Screening

**BSSE Final Year Project · Institute of Computing, KUST**  
*Mid-Term Defense: December 22, 2026*

![Flutter](https://img.shields.io/badge/Flutter-Frontend-02569B?logo=flutter&logoColor=white)
![SQLite](https://img.shields.io/badge/Persistence-SQLite-003B57?logo=sqlite&logoColor=white)
![Python](https://img.shields.io/badge/AI-Multi--Task%20Learning-3776AB?logo=python&logoColor=white)
![XAI](https://img.shields.io/badge/Explainability-SHAP%20%2F%20LIME-0D9488)
![Defense](https://img.shields.io/badge/Mid--Term-Dec%2022%2C%202026-D97706)

</div>

> **One-line pitch:** An offline-first Flutter screening app paired with relationship-aware Multi-Task Learning (MTL) and Explainable AI (SHAP / LIME) to jointly assess **stunting**, **wasting**, and **underweight** risk in children under five—without raw Z-score leakage.

---

## System Architecture

```text
+-------------------------------------------------------------------+
|                     Flutter App (nutricare/)                      |
|   Child Screening Form  --->  Local History (sqflite)  --->  UI   |
+---------------------------------+---------------------------------+
                                  |
                         Inference / API Hook
                                  v
+-------------------------------------------------------------------+
|                Multi-Task AI & XAI Layer (ml/)                    |
|   Shared + Task-Gated Heads: Stunting | Wasting | Underweight    |
|   Factor Attribution: SHAP / LIME (leakage-guarded features)      |
+-------------------------------------------------------------------+
