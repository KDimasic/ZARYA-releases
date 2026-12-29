// ZARYA round desktop R0.2. Nominal lab geometry, mm. Measure real modules first.
part="assembly"; $fn=64;
W=68; R=13; H=32; wall=2.4; lid=2.4;
lcd_y=3; glass=35.7; active=32.4; aperture=34.0;
pcb_d=38.0; pcb_tail=22.6; pcb_bottom=-25; lcd_back=7.5;
boss_xy=25; boss_d=7.8; m3=2.7;
ret_x=23.8; ret_d=6.0; ret_h=8.5; ret_hole=2.6;
module rr(w,h,r){ hull() for(x=[-w/2+r,w/2-r],y=[-h/2+r,h/2-r]) translate([x,y]) circle(r); }
module solid(w,h,r,z){linear_extrude(z) rr(w,h,r);}
module cyl(d,h){cylinder(d=d,h=h);}
module boss(x,y,d,h,hole,z0){translate([x,y,z0]) difference(){cyl(d,h);translate([0,0,-0.1])cyl(hole,h+0.2);}}
module shell(){
 difference(){
 union(){
 difference(){solid(W,W,R,H);translate([0,0,wall])solid(W-2*wall,W-2*wall,R-wall,H+0.2);}
 for(x=[-boss_xy,boss_xy],y=[-boss_xy,boss_xy])boss(x,y,boss_d,H-wall+.3,m3,wall-.3);
 for(x=[-ret_x,ret_x])boss(x,lcd_y,ret_d,ret_h-wall+.3,ret_hole,wall-.3);
 // locating pads at glass perimeter, NOT load-bearing on glass
 for(x=[-19.8,19.8])translate([x,lcd_y,wall+.4])cube([1.5,8,1.3],center=true);
 }
 // front aperture and recessed glass pocket, rear-side entry
 translate([0,lcd_y,-.1])cyl(aperture,wall+.2);
 translate([0,lcd_y,wall-1.0])cyl(glass+.7,1.1);
 // isolated bottom-zone vents, and upper electronics vent
 for(y=[-26,-22,-18,-14,12,16,20,24]) translate([-W/2-1,y,18]) rotate([0,90,0])cyl(2.4,wall+2);
 for(y=[-26,-22,-18,-14]) translate([W/2-wall-.1,y,18]) rotate([0,90,0])cyl(2.4,wall+2);
 // open-ended USB channel, no connector insertion through narrow blind hole
 translate([W/2-wall-.1,4,23])cube([wall+2,11,H-23+.2]);
 }
}
module lidpart(){
 difference(){
 union(){
 solid(W,W,R,lid);
 // segmented fit lip on edges other than USB; avoid corner screw bosses
 for(y=[-30.5,30.5])translate([-19,y-0.8,lid])cube([38,1.6,2]);
 translate([-31.0,-11,lid])cube([1.6,22,2]);
 // rails along C3 width, PCB nominal x=5.25..27.75, y=3..21
 for(y=[-.5,18.5])translate([5,y-0.8,lid])cube([23,1.6,3]);
 for(x=[7,25])translate([x,0,lid])cube([2,18,2.4]);
 // vented sensor raised pads; nominal 26 x 21
 for(x=[-11,9])translate([x,-29,lid])cube([2,19,3]);
 // partition, air circulation is not sealed; cable notch at left
 translate([-21,-8,lid])cube([47,1.8,13]);
 // printed strap paths on lid, cable-tie openings clear of PCB
 for(x=[2,14])translate([x,20,lid])cube([5,4,4]);
 for(x=[-14,12])translate([x,-33+3,lid])cube([3,5,4]);
 }
 for(x=[-boss_xy,boss_xy],y=[-boss_xy,boss_xy])translate([x,y,-.1])cyl(3.35,lid+.2);
 // strap slots through raised tabs, not through back skin
 for(x=[2,14])translate([x-.1,21,lid+1])cube([5.2,1.4,2]);
 for(x=[-14,12])translate([x-.1,-29,lid+1])cube([3.2,1.3,2]);
 // rear vent rows in separate zones
 for(x=[-11,-6,-1,4,9,14],y=[-26,-18,24])translate([x,y,-.1])cyl(2.2,lid+.2);
 }
}
module retainer(){
 difference(){
 union(){translate([-27,-2,0])cube([54,4,2]);for(x=[-ret_x,ret_x])translate([x,0,0])cyl(7,2);}
 // clear display centre and use only perimeter fingers; source bridge separated into two
 translate([-17,-4,-.1])cube([34,8,2.2]);
 for(x=[-ret_x,ret_x])translate([x,0,-.1])cyl(3.2,2.2);
 }
}
module stand(){
 // low two foot supports, soft pads can be added; shell bottom is rounded
 difference(){
 hull(){translate([-20,0,0])cube([40,34,2]);translate([-20,11,0])cube([40,12,11]);}
 translate([-17,9,3])cube([34,16,9]);
 }
}
// body sits on bottom y=-34; standalone feet are simple accessory, no claimed wall mount.
module coupon(){difference(){translate([-29,-22,0])cube([58,44,wall]);translate([0,0,-.1])cyl(aperture,wall+.2);translate([0,0,wall-1])cyl(glass+.7,1.1);}
for(x=[-ret_x,ret_x])boss(x,0,ret_d,ret_h-wall+.3,ret_hole,wall-.3);}
module lcd_ref(){color([0.06,0.12,0.17])translate([0,lcd_y,3.2])cyl(pcb_d,1.6);color([.03,.04,.05])translate([0,lcd_y,1.4])cyl(glass,1);color([.15,.22,.21])translate([-pcb_tail/2,pcb_bottom,3.2])cube([pcb_tail,18,1.6]);}
module rear_ref(){color([.12,.4,.32])translate([5.25,0,5.1])cube([22.5,18,1.6]);color("silver")translate([26,4.5,5.1])cube([4,9,3]);color([.2,.35,.2])translate([-13,-29,5.4])cube([26,21,1.6]);}
module wire(p,q,r=.75){hull(){translate(p)sphere(r=r,$fn=16);translate(q)sphere(r=r,$fn=16);}}
module wires(){for(i=[0:3]){color(["saddlebrown","ivory","orange","steelblue"][i]){wire([8+i*1.5,5,23],[8+i*1.5,5,14]);wire([8+i*1.5,5,14],[-22+i*1.5,-5,13]);wire([-22+i*1.5,-5,13],[-22+i*1.5,-18,13]);wire([-22+i*1.5,-18,13],[-11+i*1.5,-18,26]);}}}
module assembly(explode=0){
 color([.93,.91,.86])shell();lcd_ref();
 color([.75,.72,.68])translate([0,lcd_y,ret_h])retainer();
 translate([0,0,H+lid+explode])mirror([0,0,1]){color([.85,.83,.8])lidpart();rear_ref();}
 if(explode==0)wires();
}
if(part=="shell")shell();
if(part=="lid")lidpart();
if(part=="retainer")retainer();
if(part=="coupon")coupon();
if(part=="stand")stand();
if(part=="assembly")assembly();
if(part=="exploded")assembly(30);
if(part=="lcd_ref")lcd_ref();
if(part=="rear_ref")rear_ref();
if(part=="wire_ref")wires();
if(part=="check_lid")intersection(){shell();translate([0,0,H+lid])mirror([0,0,1])lidpart();}
if(part=="check_lcd")intersection(){shell();lcd_ref();}
if(part=="check_rear")intersection(){shell();translate([0,0,H+lid])mirror([0,0,1])rear_ref();}
if(part=="check_wire")intersection(){shell();wires();}
