load C:/Users/29973/Desktop/iGEM/receptor.pdb, receptor
load C:/Users/29973/Desktop/iGEM/ligand.pdb, crystal
hide everything
bg_color white
set ray_opaque_background, off
set cartoon_transparency, 0.8
show cartoon, receptor
color grey80, receptor
select pocket, byres receptor within 4.5 of crystal
show sticks, pocket
color marine, pocket
util.cnc pocket
show sticks, crystal
color magenta, crystal
util.cnc crystal
set stick_radius, 0.3

distance hbonds, crystal, receptor, 3.5, mode=2
hide labels, hbonds
color yellow, hbonds
set dash_color, yellow
set dash_gap, 0.3
set dash_radius, 0.05

zoom crystal, 8
hide labels
python
from pymol import cmd
for atom in cmd.get_model("pocket and name CA").atom:
    
    cmd.pseudoatom("lbl", pos=[atom.coord[0], atom.coord[1], atom.coord[2]], label=f"{atom.resn}{atom.resi}")
python end
hide everything, lbl
show labels, lbl

set label_size, 16
set label_color, black
set label_outline_color, white
set label_font_id, 7

set label_position, (2.5, 2.5, 10), lbl

ray 2400, 1800
png C:/Users/29973/Desktop/iGEM/figure3_closeup.png