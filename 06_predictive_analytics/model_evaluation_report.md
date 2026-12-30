# Phase 6 — Predictive Analytics & Model Evaluation Report

All models were trained using strict 80/20 train-test separation with train-only target encoding (preventing data leakage) and benchmarked against naive baselines.

> **Methodological Boundary (Time-Series Forecasting)**: Rental and sale time-series forecasting is **explicitly excluded**, because `sale_2026`, `sale_2025`, `rent_2025`, and `rent_2021` are undated listing snapshots rather than longitudinal transaction series.

## 1. Rental Price Prediction (`rental_listings`, n_train=1379, n_test=345)
| Model | Test RMSE (INR) | Test MAE (INR) | Test R² |
|---|---:|---:|---:|
| Baseline (Train Mean) | ₹21,436 | ₹14,550 | -0.0020 |
| Linear Regression (Ridge) | ₹12,532 | ₹8,101 | 0.6575 |
| **Random Forest** | **₹11,077** | **₹7,202** | **0.7324** |

## 2. Property Sale Price Prediction (`sale_benchmark`, n_train=1912, n_test=478)
| Model | Test RMSE (₹ Lakhs) | Test MAE (₹ Lakhs) | Test R² |
|---|---:|---:|---:|
| Baseline (Train Mean) | ₹85.6L | ₹62.1L | -0.0009 |
| Linear Regression (Ridge) | ₹38.7L | ₹25.9L | 0.7955 |
| Random Forest | ₹31.6L | ₹19.7L | 0.8632 |
| **Gradient Boosting** | **₹31.9L** | **₹19.6L** | **0.8608** |

## 3. Locality Segmentation (K-Means Clustering, K=4)
| Segment | Localities | Avg Median Rent (INR) | Avg Median Sale (₹ Lakhs) | Representative Localities |
|---|---:|---:|---:|---|
| IT-Hub Core | 2 | ₹24,750 | ₹191.0L | Aundh, Pimple Nilakh |
| Mid-Market Growth | 7 | ₹38,786 | ₹140.0L | Balewadi, Baner, Bavdhan, EON Free Zone |
| Premium / Affluent | 2 | ₹53,750 | ₹228.0L | Kalyani Nagar, Koregaon Park |
| Value / Peripheral | 27 | ₹20,404 | ₹82.0L | Dhanori, Dhayari, Hadapsar, Handewadi |

## 4. Pricing Outlier Detection (`rental_listings`, n=1,724)
- **Univariate IQR (1.5×IQR on monthly rent)**: 108 listings flagged.
- **Multivariate Isolation Forest (5% contamination on area, rent, rent/sqft)**: 87 listings flagged.
- **Overlap**: 52 listings flagged by both methods (primarily luxury villas/penthouses or anomalous area-to-rent ratios).

## 5. MahaRERA Completion Extension Classification (n_train=11,726, n_test=2,932)
| Model | Accuracy | F1 Score | ROC-AUC |
|---|---:|---:|---:|
| Baseline (Majority Class) | 0.5153 | 0.0000 | 0.5000 |
| Logistic Regression | 0.7183 | 0.6970 | 0.7524 |
| **Random Forest** | **0.7343** | **0.7148** | **0.8137** |
