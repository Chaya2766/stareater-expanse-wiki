module hab(r=5000,h=50000){
    union(){
        translate([0,0,r]){sphere(r);}
        translate([0,0,r]){cylinder(h=h-2*r,r=r);}
        translate([0,0,h-r]){sphere(r);}
    }
}

module band(r=5000,t=1){
    difference(){
        cylinder(center=true, h=t,r=r+0.5*t);
        cylinder(center=true, h=2*t,r=r-0.5*t);
    }
}

rotate([0,90,0]){
    %color([0.5,0.5,0.5,0.4]){hab();}
    color([1,0,0]){
        for(z=[5500:(44500-5500)/55:44500]){
            translate([0,0,z]){band(r=5000,t=40);}
        }
        for(a=[360/45:360/45:360]){
            rotate([0,0,a]){
                translate([5000,0,5500]){cube([40,40,39000]);}
            }
        }
    }
}

$vpt=[45789,-6222,6013];
$vpr=[62,0,58.6];
$vpd=46695;