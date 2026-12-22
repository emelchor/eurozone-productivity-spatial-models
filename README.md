# Spatial productivity analysis scripts

MATLAB scripts accompanying the article:

> Mihi-Ramírez, A., Melchor-Ferrer, E., & García-Rodríguez, Y. (2022). *Why Do Regions Differ in Growth? The Productivity of the Eurozone and Its Contribution to the Added Value of Its European Neighbors*. Sustainability, 14(18), 11215. https://doi.org/10.3390/su141811215

## Replication package v1.1.0

[Archived version on Zenodo](https://doi.org/10.5281/zenodo.25534099) · [GitHub release](https://github.com/emelchor/eurozone-productivity-spatial-models/releases/tag/v1.1.0)

To run all four specifications underlying Table 2, download and extract this release, start MATLAB in the repository root and run

~~~matlab
cd MATLAB
replicar
~~~

Tested with MATLAB R2024b. The entry point reads stored values without starting Excel. Keep the directory layout intact. Some education formulas reference EDUCACION32.xlsx. Leave external links unrefreshed and use the distributed workbook as saved. The external source workbook is unnecessary for this run.

| Model | Worksheet | Years | X columns | Fixed effects | N | Log likelihood |
|---|---|---|---|---|---:|---:|
| 1 SAR | TOTAL1 | 2009–2018 | F I J | Year | 220 | −428.141308 |
| 2 SAR | TOTAL2 | 2009–2018 | N I J | Country and year | 220 | −452.940854 |
| 3 SAR | TOTAL2 | 2009–2018 | M I J | Country and year | 220 | −418.229655 |
| 4 SDM | TOTAL3LN | 2005–2018 | F J R S T and their spatial lags | Year | 308 | −617.701322 |

DATOS.xlsx contains the panel. Column D is AV and H is EURO. The script row-normalizes VC2!B2:W23 in MATRICES/Matrices22 comas.xls. Country IDs run from 1 to 22 within each year. See paises.csv for country codes, years and the indicator used in the estimator.

Each run overwrites logs/modelo1.csv through modelo4.csv with estimates and t statistics in parameter order. The static reference file contraste.csv lists the terms, estimates, t statistics, normal-approximation p values, original estimation output and printed Table 2 entries in row order. All 31 estimates and corresponding statistics match the archived estimation output within 0.000001. Printed entries are provided separately for comparison. The article omits the dummy coefficient.

The two original scripts in the repository root are preserved for reference. Use MATLAB/replicar.m for the tested workflow.

## Sources and attribution

Data sources described in the article include EU KLEMS (wiiw) and ILOSTAT. The estimator directory includes sarregime_panel, f_sar2_panel and f2_sar2_panel by J. Paul Elhorst and normw by James P. LeSage. Original headers are retained. Upstream code and data remain subject to their respective terms.

These application scripts adapt MATLAB code by J. Paul Elhorst. The original attribution and reference comments have been retained in both source files. The cited two-regime approach is described in Elhorst and Fréret (2009), *Evidence of political yardstick competition in France using a two-regime spatial Durbin model with fixed effects*, Journal of Regional Science, 49, 931–951. See the [author's MATLAB software page](https://spatial-panels.com/?page_id=2) for the original code and related routines.

## License scope

The [MIT license](MATLAB/replicar.m.LICENSE) applies only to [MATLAB/replicar.m](MATLAB/replicar.m). It does not cover the two adapted application scripts, estimator routines, data, spatial weights or other repository files.
