// ZARYA OLED V0.1-night, millimetres. Nominal module model, measure first.
part="front"; oled_w=27; oled_h=27; view_w=23; view_h=12; glass_z=1.2;
W=max(68,oled_w+40); H=max(48,oled_h+14); D=28; R=7; wall=2.2;
sx=-6; pcbz=2.8; board_t=1.6; eps=0.05; $fn=36;
assert(view_w+2<oled_w && view_h+2<oled_h);
assert(oled_w+5<W-25 && oled_h+5<H);
module rr(w,h,r){hull() for(x=[-w/2+r,w/2-r],y=[-h/2+r,h/2-r])translate([x,y])circle(r);}
module rounded(w,h,r,d){linear_extrude(d)rr(w,h,r);}
module box(x,y,z,w,h,d){translate([x-w/2,y-h/2,z])cube([w,h,d]);}
module post(x,y,z,h,od,id){translate([x,y,z])difference(){cylinder(d=od,h=h);translate([0,0,-eps])cylinder(d=id,h=h+2*eps);}}
module vents(){for(y=[-12,-6,0,6,12])box(W/2-1,y,8,5,2.4,10);}
module front(){
 difference(){
 union(){
 difference(){rounded(W,H,R,D-2.4);translate([0,0,2])rounded(W-2*wall,H-2*wall,R-wall,D);}
 // PCB ledges under outer 1.5mm of board
 for(y=[-(oled_h/2-.75),oled_h/2-.75])box(sx,y,1.9,oled_w+1,1.5,pcbz-1.9);
 // side clamps: two screw posts, tabs later over PCB long edges
 for(x=[sx-oled_w/2-3.1,sx+oled_w/2+3.1])post(x,0,1.9,pcbz+board_t+0.15-1.9,5.6,1.7);
 // support rear screws
 for(x=[-W/2+6,W/2-6],y=[-H/2+6,H/2-6])post(x,y,1.9,D-2.4-1.9,6.6,2.5);
 // side sensor partition, wiring hole at back
 box(W/2-19,0,1.9,1.8,H-2*wall, D-4.9);
 }
 box(sx,0,-eps,view_w,view_h,2.2);
 vents();
 box(W/2-19,-H/2+9,D-11,4,7,10);
 // bottom USB-C, rear cover-mounted ESP
 box(sx,-H/2+1,17,13,5,10);
 }
}
module rear(){
 difference(){
 union(){
 rounded(W,H,R,2.4);
 // ESP mount: zip tie bridge slots in separate plate, nominal PCB 18x22.5.
 // PCB supported by two edge rails inside rear cover.
 for(x=[sx-8,sx+8])box(x,-H/2+14,2.3,1.8,20,2.7);
 // sensor mount strip and ventilation in sensor region
 for(y=[-7,7])box(W/2-10,y,2.3,15,2,2);
 }
 for(x=[-W/2+6,W/2-6],y=[-H/2+6,H/2-6])translate([x,y,-eps])cylinder(d=3.3,h=3);
 // screw head counterbores external
 for(x=[-W/2+6,W/2-6],y=[-H/2+6,H/2-6])translate([x,y,-eps])cylinder(d=6,h=1.4);
 for(y=[-H/2+7,-H/2+20])for(x=[sx-10.5,sx+10.5])box(x,y,-eps,2.4,5,3);
 for(y=[-5,5])for(x=[W/2-15,W/2-5])box(x,y,-eps,2.4,5,3);
 for(y=[-15,-10,0,10,15])box(W/2-9,y,-eps,8,2,3);
 }
}
// clamp placed flat for printing; two needed. screw M2, adjust with washer.
module clip(){difference(){box(0,0,0,9,7,2.4);translate([-1.9,0,-eps])cylinder(d=2.3,h=3);}}
module stand(){
 // two rails, opening D+0.7, slides vertically over case bottom midsection
 difference(){union(){rounded(15,43,3,4);for(y=[-(D+.7)/2-2,(D+.7)/2+2])box(0,y,3.8,13,4,8);}
 // clearance on sides for round edges; no lock claimed
 }
}
module coupon(){difference(){union(){box(0,0,0,oled_w+10,oled_h+10,2);for(y=[-oled_h/2+.75,oled_h/2-.75])box(0,y,1.9,oled_w+1,1.5,pcbz-1.9);for(x=[-oled_w/2-3.1,oled_w/2+3.1])post(x,0,1.9,pcbz+board_t+0.15-1.9,5.6,1.7);}box(0,0,-eps,view_w,view_h,2.2);}}
module assembly(){color("DimGray")front();color("LightGray")translate([0,0,D])mirror([0,0,1])rear();}
// collision checks in z insertion: nominal PCB/clamps fit cavity except support contacts.
// SCAD intersections used only with explicit nominal envelopes.
module screen_envelope(){box(sx,0,pcbz,oled_w,oled_h,board_t);}
module esp_envelope(){box(sx,-H/2+14,D-2.4-2.7-5,18,22.5,5);}
module sensor_envelope(){box(W/2-10,0,D-2.4-2-5,14,24,5);}
if(part=="front")front();
if(part=="rear")rear();
if(part=="clip")clip();
if(part=="stand")stand();
if(part=="coupon")coupon();
if(part=="assembly")assembly();
if(part=="test_oled")intersection(){front();screen_envelope();}
if(part=="test_esp")intersection(){front();esp_envelope();}
if(part=="test_sensor")intersection(){front();sensor_envelope();}
if(part=="test_cover")intersection(){front();translate([0,0,D])mirror([0,0,1])rear();}
module route(points,r=.65){for(i=[0:len(points)-2])hull(){translate(points[i])sphere(r);translate(points[i+1])sphere(r);}}
if(part=="test_wire")intersection(){front();union(){route([[-6,13,5],[-6,16,10],[-1,16,16],[-1,0,18],[-1,-3,20]]);route([[-1,0,18],[9,-14,18],[15,-15,21],[20,-15,21],[24,-11,20]]);}}
