---
layout: page
title: Research
permalink: /research/
description: Machine learning for single-cell analysis and translational research.
nav: false
nav_order: 3
---

I develop machine learning methods that connect patient-level clinical labels with signals measured in cells and molecules. My work models cells nested within patients, signals distributed across cell-cell interactions or genomic loci, and pretrained single-cell representations that need to be adapted to specific analysis tasks.

## From cell-level signals to patient-level predictions

Clinical labels are usually assigned to patients or samples, even when the signal that separates disease groups is limited to a subset of cells or interactions. In the COVID-19 study, **CCI-GSVA** converted cell-cell interaction activity into one score per sample and clustered patients by those scores. This allowed cell-cell communication to be compared across patients rather than only between cell types.

**scMILD** addresses the same problem with weak supervision. It treats each patient sample as a bag of cells, learns from patient-level labels, and identifies the cell subpopulations associated with classification. The model reports both the sample prediction and the cells and markers that contributed to it.

## Regulatory signals

**scTELL** identifies locus-specific transposable element accessibility in single-cell ATAC-seq data. It supports the analysis of repetitive regulatory loci whose accessibility differs across conditions or cell states. While scMILD identifies disease-associated cells, scTELL examines the regulatory loci linked to those cellular states.

## Translational molecular profiling

In collaborative translational studies, I analyze clinical cohorts using proteomic, genomic, and methylation data. This work includes kidney disease proteomics, breast cancer genomics, and pan-cancer multi-omics.

These studies keep my method development tied to clinical questions. I am interested in models that distinguish patient groups and show which cells, genes, or molecular measurements account for the distinction.

## Foundation models

**scDSTL** adapts single-cell foundation-model representations to specific downstream tasks. My current work also covers cross-disease modeling and regulatory network inference, with an emphasis on results that can be checked against clinical or biological evidence.
