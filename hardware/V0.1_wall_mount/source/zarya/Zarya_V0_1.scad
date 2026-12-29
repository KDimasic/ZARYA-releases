// ZARYA / indoor monitoring enclosure V0.1 — original parametric prototype.
// Inspiration: arch-shaped reference supplied by owner; no imported geometry.
// mm, front exterior Z=0; screen center (0,0); upward +Y.
part="body"; // [body,lid,display_tabs,sensor_cassette,mcu_sled,display_coupon]
$fn=100;
R=23; bottom=-44; D=42; wall=2.2; face=2.2; lid_t=2.4;
partition_y=-29.5;
display_window=34.6; pcb_r=19;
mount_pitch=19; mount_row=-21;
rear_points=[[-17,11],[17,11],[-19,-37],[19,-37]];
mcu_anchor=13;
eps=.03;
module arch(rad=R,b=bottom) {
 union(){circle(r=rad);translate([-rad,b])square([2*rad,-b]);}
}
module outer(){
 linear_extrude(D)arch();
}
module slot_round(w=3.6,l=6.8){
 r=1.25;
 hull()for(a=[-1,1],b=[-1,1])translate([a*(w/2-r),b*(l/2-r)])circle(r=r,$fn=32);
}
module side_vent(sign_x,z,y){
 translate([sign_x*(R-wall/2),y,z])cube([wall+2,2,6.2],center=true);
}
module bottom_vent(x,z){
 translate([x,bottom+wall/2,z])cube([2.2,wall+2,7.5],center=true);
}
module shell(){
 difference(){
  outer();
  translate([0,0,face])linear_extrude(D-face+eps)arch(R-wall,bottom+wall);
  translate([0,0,-eps])cylinder(d=display_window,h=face+2*eps);
 }
}
module rear_bosses(){
 // tapered support connects every boss to outer wall above LCD PCB
 intersection(){
  outer();
  union(){
   for(p=rear_points){
    q=p[1]>0 ? p*R/norm(p) : [p[0]>0?R:-R,p[1]];
    hull(){
      translate([q[0],q[1],11])cylinder(d=3,h=.1,$fn=24);
      translate([p[0],p[1],16])cylinder(d=6.2,h=.1,$fn=32);
    }
    translate([p[0],p[1],16])cylinder(d=6.2,h=D-16,$fn=32);
   }
  }
 }
}
module front_display_bosses(){
 // independent removable tabs; mounting zone outside narrow PCB tail
 for(x=[-15.8,15.8])translate([x,mount_row,face-.02])cylinder(d=6,h=4.4-face+.02,$fn=32);
}
module sensor_partition(){
 // extends to rear lid; small cable passage only
 translate([-(R-wall)-.1,partition_y-1,face-.02])cube([2*(R-wall)+.2,2,D-face+.02]);
}
module cassette_guides(){
 // shelf rests on these rail tops at Y=-39.0; removable from rear
 for(x=[-17.3,17.3])translate([x,-40,24.5])cube([10.5,2,31],center=true);
 translate([0,-40,9])cube([2*(R-wall),2,1.8],center=true);
}
module feet(){
 for(x=[-15,15],z=[7,35])translate([x,bottom-1.5,z])cube([6,3.02,7],center=true);
}
module body(){
 difference(){
  union(){shell();rear_bosses();front_display_bosses();sensor_partition();cassette_guides();feet();}
  // LCD mount tab pilot holes, M2.5 posts; holes from rear only
  for(x=[-15.8,15.8])translate([x,mount_row,face+.25])cylinder(d=2.1,h=4.4-face+eps);
  // rear lid pilots only (depth 5 mm)
  for(p=rear_points)translate([p[0],p[1],D-5.5])cylinder(d=2.1,h=6,$fn=24);
  // pass low-voltage sensor leads through narrow partition opening
  translate([-16.2,partition_y,22])cube([4.6,3.2,3.5],center=true);
  // air openings on both sides, under the sensitive sensor bay
  for(s=[-1,1],z=[15,24,33],y=[-34.5,-38])side_vent(s,z,y);
  for(x=[-12,-6,0,6,12],z=[17,31])bottom_vent(x,z);
  // USB cable-through opening: connector alignment depends on actual board
  translate([R-wall/2,-14,33])cube([wall+2,13,8],center=true);
 }
}
module lid(){
 difference(){
  union(){
   linear_extrude(lid_t)arch();
   // internal locating lip, 0.3 mm radial clearance
   translate([0,0,lid_t-eps])linear_extrude(2.0+eps)difference(){arch(R-wall-.35,bottom+wall+.35);arch(R-wall-1.65,bottom+wall+1.65);}
   // small stand-offs, detachable MCU sled with straps
   for(x=[-mcu_anchor,mcu_anchor])translate([x,-6,lid_t-eps])cylinder(d=5.5,h=3.8+eps,$fn=32);
  }
  for(p=rear_points)translate([p[0],p[1],-eps])cylinder(d=2.9,h=lid_t+3);
  // remove locating lip around rear boss heads to avoid collision
  for(p=rear_points)translate([p[0],p[1],lid_t])cylinder(d=7.1,h=2.4);
  // external vent slots to sensor compartment only
  for(x=[-12,-6,0,6,12])translate([x,-36,-eps])cube([2,7, lid_t+eps],center=false);
  for(x=[-mcu_anchor,mcu_anchor])translate([x,-6,lid_t+.5])cylinder(d=2.1,h=3.6);
 }
}
module one_tab(sign=1){
 // assembled PCB load rests only at the two fastening areas of tail
 difference(){
  linear_extrude(2.0)hull(){
   translate([sign*15.8,mount_row])circle(d=6.7,$fn=32);
   translate([sign*mount_pitch/2,mount_row])circle(d=8.0,$fn=32);
  }
  translate([sign*15.8,mount_row,-eps])cylinder(d=2.8,h=2.2,$fn=32);
  translate([sign*mount_pitch/2,mount_row,-eps])linear_extrude(2.2)slot_round();
 }
}
module display_tabs(){
 // two separate pieces, printed flat; spaced slightly apart
 translate([-3, -mount_row,0])one_tab(-1);
 translate([3,-mount_row,0])one_tab(1);
}
module display_coupon(){
 difference(){
  translate([-14,-5.5,0])cube([28,11,2.2]);
  for(x=[-mount_pitch/2,mount_pitch/2])translate([x,0,-eps])linear_extrude(2.4)slot_round();
 }
}
module sensor_cassette(){
 // x width30, longitudinal insertion length27; usable card envelope 26 x 21.
 // PCB secured at its edges; air openings beneath sensor, do not cover sensor ports.
 difference(){
  union(){
   translate([-15,0,0])cube([30,27,1.8]);
   for(x=[-13.9,13.9])translate([x-.75,1,1.8])cube([1.5,25,1.5]);
  }
  for(x=[-10,-5,0,5,10],y=[7,17])translate([x-1.5,y,-eps])cube([3,7,2]);
  for(x=[-12,12],y=[3,24])translate([x,y,-eps])cylinder(d=3,h=2.2,$fn=24);
 }
}
module mcu_sled(){
 // adjustable tie slots; verify actual Super Mini connector position
 difference(){
   translate([-15.5,-12,0])cube([31,24,2.0]);
   for(x=[-mcu_anchor,mcu_anchor])translate([x,0,-eps])cylinder(d=2.8,h=2.2,$fn=24);
   for(x=[-9.5,9.5],y=[-7,7])translate([x-3,y-1.4,-eps])cube([6,2.8,2.2]);
   translate([-5,-8,-eps])cube([10,16,2.2]);
 }
}
if(part=="body")body();
if(part=="lid")lid();
if(part=="display_tabs")display_tabs();
if(part=="sensor_cassette")sensor_cassette();
if(part=="mcu_sled")mcu_sled();
if(part=="display_coupon")display_coupon();
