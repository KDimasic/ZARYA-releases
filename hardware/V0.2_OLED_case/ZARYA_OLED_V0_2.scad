// ZARYA OLED V0.2-night, millimetres. Nominal module model, measure first.
part="front"; oled_w=26; oled_h=26; fit_clear=0.5; stop_t=1.5; hole_x=22; hole_y=22; hole_pilot=1.7; glass_w=27.1; glass_h=19.7; glass_y=-0.6; glass_floor=0.65; view_w=23; view_h=12; glass_z=1.2;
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
 // Stepped guides: 26.5 mm clear between raised stops; PCB rests on lower ledges.
 oled_seat(sx);
 // support rear screws
 for(x=[-W/2+6,W/2-6],y=[-H/2+6,H/2-6])post(x,y,1.9,D-2.4-1.9,6.6,2.5);
 // side sensor partition, wiring hole at back
 box(W/2-19,0,1.9,1.8,H-2*wall, D-4.9);
 }
 oled_cut(sx);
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
// Four locating stops form a 26.5 mm clear square above the PCB support plane.
// Four M2 screw pilots are nominal from photo; adjust hole_x/hole_y after measuring.
module oled_seat(cx){
 for(s=[-1,1]){
  box(cx,s*(oled_h/2+fit_clear/2+stop_t/2),1.9,10,stop_t,pcbz+board_t-1.9);
  box(cx+s*(oled_w/2+fit_clear/2+stop_t/2),0,1.9,stop_t,12,pcbz+board_t-1.9);
 }
 for(x=[-hole_x/2,hole_x/2],y=[-hole_y/2,hole_y/2])
  translate([cx+x,y,1.9])cylinder(d=4.2,h=pcbz-1.9);
}
module oled_cut(cx){
 // Through viewing window; rear glass recess leaves a thin front bezel.
 box(cx,0,-eps,view_w,view_h,pcbz+eps);
 box(cx,glass_y,glass_floor,glass_w,glass_h,pcbz-glass_floor+eps);
 for(x=[-hole_x/2,hole_x/2],y=[-hole_y/2,hole_y/2])
  translate([cx+x,y,glass_floor])cylinder(d=hole_pilot,h=pcbz-glass_floor+eps);
}
module coupon(){difference(){union(){box(0,0,0,oled_w+12,oled_h+10,2);oled_seat(0);}oled_cut(0);}}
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

// Clearance check: board lowered vertically between the raised stops.
if(part=="test_insertion")intersection(){front();box(sx,0,pcbz+0.02,oled_w,oled_h,board_t+10);}

if(part=="test_glass")intersection(){front();box(sx,glass_y,0.9,26.7,19.26,1.85);}
