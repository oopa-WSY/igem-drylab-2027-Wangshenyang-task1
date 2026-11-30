load C:/Users/29973/Desktop/iGEM/receptor.pdb, receptor
load C:/Users/29973/Desktop/iGEM/ligand.pdb, crystal
load C:/Users/29973/Desktop/iGEM/vina_out_extreme.pdbqt, vina, 1
hide everything
bg_color white
set ray_opaque_background, off
set cartoon_transparency, 0.8
show cartoon, receptor
color grey80, receptor
show sticks, crystal
color cyan, crystal
util.cnc crystal
show sticks, vina
color salmon, vina
util.cnc vina
set stick_radius, 0.4
zoom crystal, 10
set label_color, black
set label_size, 28
set label_outline_color, white
pseudoatom mytext, pos=[-5, 35, 5], label="RMSD = 6.62 A"

ray 2400, 1800
png C:/Users/29973/Desktop/iGEM/figure2_superposition.png