# OncoPath examples in jamovi

Open **☰ → Open → Data Library → OncoPath**, then choose an example. Read the note above the
results. Select an analysis to inspect the variable assignments and options. Save a copy via
**Save As** before experimenting. The examples use synthetic data.

| Workbook | Saved setups | What to inspect |
| --- | --- | --- |
| Swimmer Plot Analysis | **Milestones and observed follow-up** uses four time columns. **Event markers and reverse Kaplan–Meier** uses EventType, EventTime and explicit Yes/No event coding. | Compare the timeline markers, follow-up estimators and status arrows. Both response summaries use all 20 patients. |
| Waterfall Plot | **Percentage change by treatment arm** uses one signed percentage per patient and exact binomial intervals. | Compare the plot and response summaries by arm. Negative change means shrinkage. |
| Waterfall and Spider Plot | **Raw measurements, waterfall and spider plot** uses repeated measurements in millimetres and visit times in months. | The trajectories show change over time. In the duration table, use the analysis’s progression and censoring definitions. |
| Diagnostic Test Meta-Analysis | **Bivariate REML with imaging modality** includes a moderator and Deeks’ assessment. **Fixed effects with 90% confidence level** omits the moderator. | Compare pooled estimates and confidence limits. The random-effects analysis also estimates a prediction interval. |
| IHC Heterogeneity | **Four biopsies against whole-section reference** includes spatial compartments. **Comparison between regions without a reference** leaves the comparator empty. | Compare paired bias and limits of agreement. Review how the complete-set regional mean and the bias margin enter the reference comparison. |
| Pathology Interrater Style Clustering | **Multi-reader agreement, consensus and style** uses 12 readers. **Two readers with quadratic weights** uses readers A and B. | Inspect the ordinal level order, chance-corrected agreement and exploratory group assignments. |
| IHC Reader Reproducibility (Clinical Cutoff) | **Numeric cutoff and patient-cluster intervals**, **Ordinal cutoff and adjacent categories**, and **Binary calls and nondiagnostic results**. | Compare the overall and near-cutoff denominators. In the binary setup, compare determinate-only estimates and the effects of counting indeterminate calls in the all-observed table. |

The figures and tables illustrate research workflows. Use a protocol-defined response endpoint
for a clinical trial, an appropriate reference for diagnostic accuracy, and a prespecified
clinical margin for IHC comparisons.
