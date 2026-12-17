//
// ktRACK54
//
//

gap1 = 0.001;
gap2 = 0.002;

th = 2;

2nd();

//aaa();


module aaa()
{
difference()
{
    union()
    {
        translate([-25/2, 0, 0]) cube([25, 25, 10]);
    }
    #cable();
}
}



module cable()
{
translate([0, (5.4+1)-gap1, (7.9+1)/2-gap1])
difference()
{
    union()
    {
        translate([-(13)/2+((7.9+1)/2), 0, 0]) rotate([90, 0, 0]) cylinder(h=(5.4+1), r=(7.9+1)/2, $fn=100);
        translate([-(13)/2+((7.9+1)/2), -(5.4+1), -(7.9+1)/2]) cube([(13)/2-((7.9+1)/4), (5.4+1), (7.9+1)]);
        translate([+(13)/2-((7.9+1)/2), 0, 0]) rotate([90, 0, 0]) cylinder(h=(5.4+1), r=(7.9+1)/2, $fn=100);

        //translate([-(7.1+1)/2, 0, -(7.9+1)/2]) cube([(7.1+1), 1, (7.9+1)/2]);
        translate([0, 1, -(7.9+1)/2]) cylinder(h=(7.9+1), r=(7.9+1)/2, $fn=100);
        rotate([0, 0, 40]) translate([-(7.4+1)/2, 0, -(7.9+1)/2]) cube([(7.4+1), 29+5, (7.9+1)]);

        translate([-(10)/2, -(5.4+1), -(7.9+1)/2-1]) cube([10, (5.4+1), (7.9+1)]);
    }
}
}



module 2nd()
{
difference()
{
    union()
    {
        translate([-225+(45+0.5)+5, 56.15+0.5+th*2-4, -2-th]) cube([230, 20, 12+th]);
        translate([0-45-50-th, 0, -2-th]) cube([45+45+th+45, 56.15+0.5+th*2+12, 12+th]);
        translate([(45+0.5)/2+th-45/2-th, 0, -2-th]) cube([45+0.5+th*2, 56.15+0.5+th*2+12, 12+th]);

        translate([-220+(45+0.5)+5, 56.15+0.5+th*2-4+18-10, -2-th]) rotate([-20, 0, 0]) cube([10, 20, 80]);
        translate([-220+(45+0.5)+5+220-10, 56.15+0.5+th*2-4+18-10, -2-th]) rotate([-20, 0, 0]) cube([10, 20, 80]);

        translate([-220+(45+0.5)+5, 56.15+0.5+th*2-4+18-10+40, -2-th-5]) rotate([15, 0, 0]) cube([10, 20, 80]);
        translate([-220+(45+0.5)+5+220-10, 56.15+0.5+th*2-4+18-10+40, -2-th-5]) rotate([15, 0, 0]) cube([10, 20, 80]);
    }

    #translate([-45-50/2-th, 50/2, -12.5+11]) SWBT_UNIT();
    #translate([-50/2, 50/2, -2]) AQARA_UNIT();
    #translate([45/2+th, 40/2+th, th-1-4]) BUTTON_UNIT_UGREEN2();
    
    
    #translate([-225+(45+0.5)+5, 56.15+0.5+th*2, 10-2+3]) rotate([-20, 0, 0]) cube([230, 13, 100]);
    #translate([-225+(45+0.5)+5, 56.15+0.5+th*2-30, 10-2+30]) rotate([-20, 0, 0]) cube([230, 13+30, 100]);

        #translate([-220+(45+0.5)+5, 56.15+0.5+th*2-4+18-10+40+17, -2-th-5]) rotate([15, 0, 0]) cube([10, 20, 180]);
        #translate([-220+(45+0.5)+5+220-10, 56.15+0.5+th*2-4+18-10+40+17, -2-th-5]) rotate([15, 0, 0]) cube([10, 20, 180]);


    translate([-220+(45+0.5)+5, 0, -4-100]) cube([300, 300, 100]);
    
    #translate([-152, 56.15+0.5+th*2-4, -2-th]) cable();
}
translate([-225+(45+0.5)+5, 56.15+0.5+th*2-4+3, -2-th+(12+th)]) cube([230, 3, 3]);
}




module 1st()
{
difference()
{
    union()
    {
        translate([0-45+th, 0, -2-th]) cube([45+45+th+38+45, 50, 12+th]);
        translate([(45+0.5)/2+th-45/2-th, 0, -2-th]) cube([45+0.5+th*2, 56.15+0.5+th*2, 12+th]);
    }
    translate([-45+45/2+th, 50/2, -12.5+11]) SWBT_UNIT();
    translate([45/2+th, 40/2+th, th-1]) BUTTON_UNIT_UGREEN();
    translate([45/2+th+38+th, 50-24.6/2-2, 12-th-9.5]) M5ATOM_UNIT();
    translate([45/2+38+45, 50/2, -2]) AQARA_UNIT();
    
    
    //translate([-100, 0, -2-th]) cube([100, 100, 100]);
    //translate([45+th*2, 0, -2-th]) cube([100, 100, 100]);
    //translate([0, 0, -100-1]) cube([100, 100, 100]);
}
}



module BOTTOM()
{
difference()
{
    union()
    {
        translate([0-45, 0, -(5+th)]) cube([50+19*1+th*2+45, 50, 5+th]);
    }
    translate([th, th, -(5)+gap1]) cube([(50+19*1+th)-th*2, (50)-th*2, 5]);

    translate([4, 4, 0]) NEJI_BOTTOM2();
    translate([4, 50-4, 0]) rotate([0, 0, 180]) NEJI_BOTTOM2();
    translate([45, 4, 0]) NEJI_BOTTOM2();
    translate([45, 50-4, 0]) rotate([0, 0, 180]) NEJI_BOTTOM2();
    translate([(50+19*4+th)-4, 4, 0]) NEJI_BOTTOM2();
    translate([(50+19*4+th)-4, 50-4, 0]) rotate([0, 0, 180]) NEJI_BOTTOM2();

    translate([20, 50-5, -3]) cube([10, 5, 3]);
    
    translate([-45+45/2, 50/2, -12.5+11]) SWBT_UNIT();
}
    translate([4, 4, 0]) NEJI_BOTTOM();
    translate([4, 50-4, 0]) rotate([0, 0, 180+90]) NEJI_BOTTOM();
    translate([45, 4, 0]) rotate([0, 0, 90]) NEJI_BOTTOM();
    translate([45, 50-4, 0]) rotate([0, 0, 180]) NEJI_BOTTOM();
}


module TOP()
{
difference()
{
    union()
    {
        translate([0-45, 0, 0]) cube([50+19*1+th*2+45, 50, 11]);
    }
    translate([50, 50/2-(18*2)/2, 4.5-gap1]) cube([19*1, 18*2, 11]);
    
    translate([45/2+th, 40/2+th, th]) BUTTON_UNIT_UGREEN();
    translate([50+19/2,      50/2+18/2, 4.5]) SW_UNIT();
    translate([50+19/2,      50/2-18/2, 4.5]) SW_UNIT();
    
    translate([4, 4, 0]) NEJI_TOP();
    translate([4, 50-4, 0]) NEJI_TOP();
    translate([45, 4, 0]) NEJI_TOP();
    translate([45, 50-4, 0]) NEJI_TOP();
    translate([(50+19*4+th)-4, 4, 0]) NEJI_TOP();
    translate([(50+19*4+th)-4, 50-4, 0]) NEJI_TOP();
    
    translate([-45+45/2, 50/2, -12.5+11]) SWBT_UNIT();
}
}


module BUTTON_SHOKZ()
{
difference()
{
    union()
    {
        translate([0, 0, 0]) cube([68, 68, 13]);
    }
}
}


module BUTTON_UNIT()
{
difference()
{
    union()
    {
        translate([-13/2, 0, 0]) cube([13, 8+41/2, 11]);
        translate([-25/2, 0, 0]) cube([25, 8+35/2, 11]);
        translate([0, 0, 0]) resize([45, 41, 11]) cylinder(h=1, r=1, $fn=100);

        translate([-25/2, -25/2, -50+gap1]) cube([25, 25, 50]);
    }
    translate([ 21, 29, 0]) cylinder(h=11, r=30/2, $fn=100);
    translate([-21, 29, 0]) cylinder(h=11, r=30/2, $fn=100);

}
}

module BUTTON_UNIT_UGREEN()
{
difference()
{
    union()
    {
        translate([-6/2, -41/2+56, 0]) cube([6, 10, 13]);
        translate([-(45+0.5)/2, -41/2, 0]) cube([45+0.5, (56.15+0.5), 13]);

        translate([-25/2, -25/2, -50+gap1]) cube([25, 25, 50]);
    }
}
}
module BUTTON_UNIT_UGREEN2()
{
difference()
{
    union()
    {
        translate([-6/2, -41/2+56, -4]) cube([6, 10, 13]);
        translate([-6/2, -41/2+56, -4]) cube([6, 10+30, 13-2]);
        translate([-(45+0.5)/2, -41/2, 0]) cube([45+0.5, (56.15+0.5), 13-5]);
        translate([-(45+0.5)/2+5, -41/2, 0]) cube([45+0.5-5*2, (56.15+0.5), 13]);
        translate([-(45+0.5)/2+5, -41/2, 13-5]) rotate([-90, 0, 0]) cylinder(h=(56.15+0.5), r=5, $fn=100);
        translate([-(45+0.5)/2+(45+0.5)-5, -41/2, 13-5]) rotate([-90, 0, 0]) cylinder(h=(56.15+0.5), r=5, $fn=100);

        translate([-(45+0.5)/2, -41/2, -50+gap1]) cube([45+0.5, (56.15+0.5), 50]);
    }
}
}
module SW_UNIT()
{
translate([-(14-0.25)/2, -14/2, 0])
difference()
{
    union()
    {
        translate([0, 0, -50]) cube([14-0.25, 14, 50]);
        translate([14, 14, -1.5]) rotate([90, 0, 0]) cylinder(h=14, r=1, $fn=3);
        translate([0, 0, -1.5]) rotate([90, 0, 180]) cylinder(h=14, r=1, $fn=3);
    }
}
}

module SWBT_UNIT(RR=6)
{
difference()
{
    union()
    {
        $fn=100;
        translate([-(37.5-RR*2)/2, -(43.5-RR*2)/2, 0])
        minkowski()
        {
            cube([37.5-RR*2, 43.5-RR*2, 12.5-1+gap1]);
            cylinder(r=RR, h=1);
        }
        translate([-27/2, -27/2, -50+gap1]) cube([27, 27, 50]);
    }
}
}

module AQARA_UNIT(RR=9)
{
difference()
{
    union()
    {
        $fn=100;
        translate([-(45-RR*2)/2, -(45.1-RR*2)/2, 0])
        minkowski()
        {
            cube([45-RR*2, 45.1-RR*2, 12-1+gap1]);
            cylinder(r=RR, h=1);
        }
        translate([0, 0, -(20-1)+gap1]) cylinder(h=20, r=40/2, $fn=100);
    }
}
}

module M5ATOM_UNIT(RR=3.5)
{
difference()
{
    union()
    {
        $fn=100;
        translate([-(24.6-RR*2)/2, -(24.6-RR*2)/2, 0])
        minkowski()
        {
            cube([24.6-RR*2, 24.6-RR*2, 9.5-1+gap1]);
            cylinder(r=RR, h=1);
        }
        translate([-15/2, -15/2, -50+gap1]) cube([15, 15, 50]);
        
        translate([-8.5/2, 24.6/2, 9.5-2.5]) cube([8.5, 2+gap2, 2.5+gap1]);
    }
}
}

module NEJI_TOP()
{
difference()
{
    union()
    {
        translate([0, 0, 1]) cylinder(h=20, r=6/2, $fn=100);
        translate([0, 0, -(20-1)+gap1]) cylinder(h=20, r=3.5/2, $fn=100);
    }
}
}
module NEJI_BOTTOM(H=5)
{
difference()
{
    union()
    {
        translate([-6/2, -6/2, -H]) cube([6, 6, H]);
    }
    translate([-5/2, -5/2, -3-1]) cube([5.75, 5.75, 2.5]);
    
    translate([0, 0, -(H-1)+gap1]) cylinder(h=H-1, r=3.5/2, $fn=100);
}
}
module NEJI_BOTTOM2(H=5)
{
difference()
{
    translate([-5/2, -5/2, -3-1]) cube([5.75, 5.75, 2.5]);
}
}