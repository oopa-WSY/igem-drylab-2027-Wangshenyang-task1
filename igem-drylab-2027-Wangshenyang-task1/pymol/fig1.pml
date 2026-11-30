load C:/Users/29973/Desktop/iGEM/receptor.pdb, receptor
load C:/Users/29973/Desktop/iGEM/ligand.pdb, crystal
hide everything
bg_color white
set ray_opaque_background, off
show cartoon, receptor
color slate, receptor
show sticks, crystal
color magenta, crystal
util.cnc crystal
set stick_radius, 0.3
zoom crystal, 12
ray 2400, 1800
png C:/Users/29973/Desktop/iGEM/figure1_overview.png