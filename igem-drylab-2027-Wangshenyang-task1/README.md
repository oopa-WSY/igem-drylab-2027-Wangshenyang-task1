# iGEM DryLab 2027 - Task 1: Re-docking & Visualization

## Overview
This repository contains the deliverables for Task 1, performing a re-docking experiment of Benzamidine (BEN) into the bovine trypsin structure (PDB ID: 3PTB) using AutoDock Vina, and rendering three publication-quality figures using PyMOL.

## Environment Setup
- **OS**: Windows 11 (64-bit)
- **Environment**: Miniconda (isolated `docking` environment)
- **Tools**: 
  - AutoDock Vina v1.2.7 (Windows standalone executable)
  - Open Babel (installed via `conda-forge`)
  - PyMOL Open-Source (installed via `conda-forge`)

## Reproduction Workflow
1. **Preparation**: Downloaded `3PTB.pdb` from RCSB PDB. Opened in PyMOL to remove water molecules (`resn HOH`) and calcium ions (`resn CA`). Extracted the receptor protein and the ligand (BEN) into separate `receptor.pdb` and `ligand.pdb` files.
2. **Format Conversion**: Used Open Babel to convert both files to Vina-compatible formats, adding hydrogens and assigning charges: `obabel ligand.pdb -O ligand_ph74.pdbqt -p 7.4`.
3. **Grid Box**: Calculated the geometric center of the original ligand coordinates using a Python script. The grid box was initially set to 22 Å and later reduced to **14 x 14 x 14 Å** centered at (X: -1.759, Y: 14.461, Z: 16.916) to improve reproduction accuracy.
4. **Docking**: Ran AutoDock Vina with `exhaustiveness=128`. The best-scoring pose achieved an affinity of -4.68 kcal/mol.
5. **Visualization**: Used PyMOL scripts to generate three white-background, ray-traced (2400x1800 px) figures, overriding default color schemes for high visual polish.

## Figures
- **Figure 1**: Overall view of the Bovine Trypsin protein (light purple) and the Benzamidine ligand (magenta) binding within the S1 pocket. 
- **Figure 2**: Superposition of the experimental crystal pose (cyan) and the Vina predicted pose (salmon). The predicted pose deviated from the true binding site with an **RMSD of 6.62 Å**.
- **Figure 3**: Close-up view of the binding pocket. Key surrounding amino acid residues are labeled, and potential hydrogen bonds (distances < 3.5 Å) between the ligand and the protein (e.g., Asp189, Ser190) are shown as yellow dashed lines.

## Answers to Questions

**1. In three to five sentences, explain what re-docking is actually validating.**
Re-docking validates the reliability and accuracy of a docking program's scoring function and search algorithm for a specific protein-ligand system. By extracting a ligand from its experimentally determined crystal structure and docking it back in, we can compare the predicted pose to the "ground truth." If the predicted pose closely matches the experimental one (typically RMSD < 2 Å), it indicates that the workflow parameters (grid box, protonation states, etc.) are appropriate and the tool can accurately predict binding modes for this target. It acts as a sanity check before docking novel, unknown compounds.

**2. What RMSD did you obtain? Based on the 2 Å convention, was the reproduction successful?**
The final RMSD obtained was **6.62 Å**. Based on the 2 Å convention, this reproduction was **not successful**. However, through iterative troubleshooting, I reduced the initial RMSD from 12.78 Å to 6.62 Å. The predicted pose shifted into the correct pocket but flipped orientation.

**3. Which step took the longest to resolve, and how did you ultimately overcome it?**
The most time-consuming step was troubleshooting the large initial RMSD (12.78 Å). To overcome this, I first adjusted the ligand's protonation state using `obabel -p 7.4` to ensure physiological charge, but the deviation persisted. I then systematically reduced the docking grid box size from 22 Å to 14 Å and increased exhaustiveness. This successfully forced the ligand back into the correct S1 pocket, reducing the RMSD to 6.62 Å. The remaining deviation is likely due to the ligand's small size and symmetry, causing Vina to predict a flipped orientation within the pocket due to scoring function limitations with small rigid molecules.