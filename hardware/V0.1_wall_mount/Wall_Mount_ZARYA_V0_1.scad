// ZARYA mechanical test prototype.
// Coordinates: x right, y upward (device in use), z from wall toward device.
// All dimensions mm; do not scale. Physical coupons and dummy load required.
use <source/zarya/Zarya_V0_1.scad>
$fn=64;
product="zarya"; // [zarya,coupon]
assert(product=="zarya" || product=="coupon","Use this project variant only");
part="wall_plate"; // [wall_plate,spacer,adapter,rear,coupon_wall,coupon_adapter,assembly]
shift_y=0; // kinematic offset, +9 approach; 0 nominal; -0.35 gravity contact
shift_x=0; // lateral play ±0.5
shift_z=0; // pull away from wall
deflect=0; // tooth displacement inward (mm); static print is zero
c=16;
hook_centres=(product=="coupon"?[7.4]:[-7.4,7.4]);
left_edge=(product=="coupon"?-5.7:-15.3);
tab_outer=25.8;
case_half=23;
y_device=-5;
wall_screw_y=[2,-16];
adapter_screw_y=[4,-14];
eps=.025;
plate_t=4; spacer_t=2;
hook_w=8; mouth_w=9.0; bar_w=13;
receiver_back_z=13.5; adapter_t=2;
spring_w=2.0; reed_y0=8.5; reed_bottom=-22.0;
tooth_y=-12.0;
slot_min=c+2.0; slot_max=c+5.2;
tooth_tip=c+3.4;
stop_x=c-5.1; // 4.1 mm max free-end inward travel
// Rounded rectangle in XY.
module rr(x1,x2,y1,y2,r=1.5){
 hull()for(x=[x1+r,x2-r],y=[y1+r,y2-r])translate([x,y])circle(r=r);
}
module box(x1,x2,y1,y2,z1,z2){translate([x1,y1,z1])cube([x2-x1,y2-y1,z2-z1]);}
module rigid_2d(){
 union(){
  rr(left_edge,stop_x,-22.5,20,1.5);
  translate([stop_x-eps,8.0])square([c+spring_w/2+0.9-stop_x+eps,10]);
  translate([stop_x-2.8,-22.1])square([2.8,4.1]);
 }
}
module wall_screw_holes(head=true){
 for(y=wall_screw_y){
   translate([0,y,-eps])cylinder(d=4.45,h=plate_t+2*eps);
   // Flat head recess, screw head must be below face
   if(head)translate([0,y,2.15])cylinder(d=8.7,h=1.9+eps);
 }
}
module upper_hook(x){
 union(){
  box(x-hook_w/2,x+hook_w/2,8.5,12,plate_t-eps,10.2);
  box(x-hook_w/2,x+hook_w/2,11.98,16,8.3,10.2);
 }
}
// Approximate bent cantilever for kinematic clearance (no FEA, no strength claim).
function load_len()=reed_y0-tooth_y;
function reed_disp(y,d)=let(s=max(0,reed_y0-y),L=load_len()) s<=L?d*s*s*(3*L-s)/(2*L*L*L):d*(1+1.5*(s-L)/L);
module beam_section(y,d){box(c-spring_w/2-reed_disp(y,d),c+spring_w/2-reed_disp(y,d),y-.08,y+.08,0,4);}
module spring_beam(d=0){
 for(i=[0:29])hull(){
  beam_section(reed_y0+(reed_bottom-reed_y0)*i/30,d);
  beam_section(reed_y0+(reed_bottom-reed_y0)*(i+1)/30,d);
 }
}
module tooth_shape(tip){
 polygon([[c-.95,-14.0],[tip,-14.0],[tip,-12.65],[c+1.0,-9.8],[c-.95,-9.8]]);
}
module tooth(d=0){
 translate([-d,0,0])union(){
  hull(){
   translate([0,0,3.88])linear_extrude(.1)tooth_shape(c+.95);
   translate([0,0,5.8])linear_extrude(.1)tooth_shape(tooth_tip);
  }
  translate([0,0,5.79])linear_extrude(2.61)tooth_shape(tooth_tip);
 }
}
module button(d=0){
 dy=-20.5;
 translate([-reed_disp(dy,d),0,0])box(c-1.0,tab_outer,-22.0,-19.0,0,4);
}
module wall_plate(d=0){
 difference(){
  union(){
   linear_extrude(plate_t)rigid_2d();
   for(x=hook_centres)upper_hook(x);
   spring_beam(d);tooth(d);button(d);
  }
  wall_screw_holes();
 }
}
module spacer(){
 difference(){
  linear_extrude(spacer_t)rigid_2d();
  for(y=wall_screw_y)translate([0,y,-eps])cylinder(d=4.7,h=spacer_t+2*eps);
 }
}
module socket(x){
 union(){
  // mass bears on this crossbar; hook can enter open bottom.
  box(x-bar_w/2,x+bar_w/2,12.35,17.3,5.0,7.8);
  box(x-bar_w/2,x+bar_w/2,17.27,20,5.0,11.6);
  for(s=[-1,1]){
   if(s<0)box(x-bar_w/2,x-mouth_w/2,12.35,20,5.0,11.6);
   else box(x+mouth_w/2,x+bar_w/2,12.35,20,5.0,11.6);
  }
 }
}
module catch_piece(){
 difference(){
  box(slot_min,slot_max,-18.0,-6.0,5.0,11.65);
  box(slot_min-eps,slot_max+eps,-14.6,-9.2,4.9,9.6);
 }
}
module adapter_outline(){
 union(){
  rr(-9.5,9.5,-19,20,1.0);
  translate([min(hook_centres)-bar_w/2,11.8])square([max(hook_centres)-min(hook_centres)+bar_w,8.2]);
  translate([-9.5,-19])square([slot_max+9.5,13.2]);
  for(s=[-1,1]){
   px=8;
   translate([s*px,-11.5])circle(d=5.6);
   hull(){
    translate([s*px,-11.5])circle(d=5.6);
    translate([s*8,-11.5])circle(d=5.6);
   }
  }
 }
}
module adapter(){
 difference(){
  union(){
   translate([0,0,receiver_back_z-adapter_t])linear_extrude(adapter_t)adapter_outline();
   for(x=hook_centres)socket(x);
   catch_piece();
   // lower contact pads reduce rocking from handling
   for(s=[-1,1])translate([s*(8),-11.5,4.5])cylinder(d=5.6,h=7.1);
  }
  for(y=adapter_screw_y)translate([0,y,11.4])cylinder(d=3.4,h=2.3);
 }
}
module nut_bosses(depth){
 for(y=adapter_screw_y)translate([0,y+y_device,0])cylinder(d=9,h=depth);
}
module nut_holes(depth,bottom_z){
 for(y=adapter_screw_y){
  translate([0,y+y_device,-eps])cylinder(d=3.35,h=depth+.2);
  // hex AF5.8 (normal M3 nut nominal AF5.5); insert from interior.
  translate([0,y+y_device,bottom_z])rotate([0,0,30])cylinder(d=5.8/cos(30),h=depth-bottom_z+.2,$fn=6);
 }
}
module new_rear(){
 depth=5.5;
 bottom_z=2.8;
 difference(){
  union(){
   lid();
   nut_bosses(depth);
  }
  nut_holes(depth,bottom_z);
 }
}
module adapter_print(){translate([0,0,receiver_back_z])rotate([180,0,0])adapter();}
module adjusted_adapter(){translate([shift_x,shift_y,shift_z])adapter();}
module model_case(){
 // exterior rear at z=13.5; front points +z. The case itself is not printed in this orientation.
 translate([shift_x,shift_y-y_device,receiver_back_z+shift_z]){
  new_rear();
  {
   translate([0,0,44.4])rotate([0,180,0])import("source/zarya/zarya_body.stl");
  }
 }
}
module coupon_cut(){
 // Compact actual hook and latch on the small Zarya plate are the universal profile.
 // Retain the actual whole spring length and two screw holes, no fake shortened fatigue coupon.
 if($children>0)intersection(){
  children();
  box(-6.5,tab_outer+.3,-22.1,20.1,-eps,14);
 }
}
if(part=="wall_plate")wall_plate();
if(part=="spacer")spacer();
if(part=="adapter")adapter_print();
if(part=="rear")new_rear();
if(part=="coupon_wall")wall_plate();
if(part=="coupon_adapter")adapter_print();
if(part=="assembly"){
 color("gray")translate([0,0,-spacer_t])spacer();
 color("SteelBlue")wall_plate(deflect);
 color("Orange")adjusted_adapter();
 color("silver")model_case();
}
// CSG checks at given offsets; coplanar touching is permitted for weight-bearing surfaces.
if(part=="check_plate_adapter")intersection(){wall_plate(deflect);adjusted_adapter();}
if(part=="check_plate_case")intersection(){wall_plate(deflect);model_case();}
if(part=="check_spacer_spring")intersection(){translate([0,0,-spacer_t])spacer();wall_plate(deflect);}

if(part=="check_adapter_rear")intersection(){adapter();translate([0,-y_device,receiver_back_z])new_rear();}
if(part=="check_plate_rear_only")intersection(){wall_plate(deflect);translate([shift_x,shift_y-y_device,receiver_back_z+shift_z])new_rear();}
if(part=="check_lower_spacer")intersection(){translate([0,0,-spacer_t])spacer();spring_beam(deflect);}
if(part=="check_sled")intersection(){new_rear();translate([0,-6,6.2])import("source/zarya/zarya_mcu_sled.stl");}
