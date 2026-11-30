# AI Usage Declaration

## Environment & Model
- **AI Tool Used**: ChatGPT / Claude (via chat interface)
- **Environment**: Web browser

## AI-Assisted Components
The AI was utilized as a troubleshooting guide and scripting assistant due to my unfamiliarity with molecular docking. Specifically, AI assisted with:
1. **Environment Troubleshooting**: AI helped diagnose Conda package errors, recommended the Windows standalone `vina.exe` to bypass dependency issues, and guided the fix for Open Babel's DLL missing errors.
2. **Script Generation**: Python scripts used to calculate the geometric center of the ligand and PyMOL `.pml` rendering scripts were generated with AI assistance.
3. **Workflow Structuring**: AI provided step-by-step command-line prompts for file conversion, docking configuration, and rendering.

## Human Verification
All commands were executed locally on my machine. I manually inspected the PyMOL GUI to verify the removal of water molecules and calcium ions. The final RMSD calculations, the reduction of the grid box, and figure aesthetics were evaluated and adjusted through trial and error by myself.