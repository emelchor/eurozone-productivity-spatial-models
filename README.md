# Spatial productivity analysis scripts

MATLAB scripts accompanying the article:

> Mihi-Ramírez, A., Melchor-Ferrer, E., & García-Rodríguez, Y. (2022). *Why Do Regions Differ in Growth? The Productivity of the Eurozone and Its Contribution to the Added Value of Its European Neighbors*. Sustainability, 14(18), 11215. https://doi.org/10.3390/su141811215

## Files

- `sarregime_panel_euro_SAR.m`: application script for the SAR specification.
- `sarregime_panel_euro_SAR_SDM_comp.m`: application script comparing the SAR and SDM specifications.

## Attribution and provenance

These application scripts adapt MATLAB code by J. Paul Elhorst. The original attribution and reference comments have been retained in both source files. The cited two-regime approach is described in Elhorst and Fréret (2009), *Evidence of political yardstick competition in France using a two-regime spatial Durbin model with fixed effects*, Journal of Regional Science, 49, 931–951. See the [author's MATLAB software page](https://spatial-panels.com/?page_id=2) for the original code and related routines.

This repository contains the two application scripts supplied for the article; it is not the complete Elhorst software package. It does not add a license to upstream code.

## Inputs and dependencies

The scripts expect the data workbook `../DATOS.xlsx`, the matrix workbook `../MATRICES/Matrices22 comas.xls`, and MATLAB spatial-panel routines including `sarregime_panel`, `normw`, and `prt_spreg`. Those workbooks and supporting routines are not included here. The scripts have not been independently tested as part of this repository.
