use <pathouse.scad>


intersection(){
translate([75,75,75]){pathouse([0,0,1]);}
union(){
    translate([76,76,-1])cube([5100+1,4924+1,4900+1]);
    //translate([76,76,-1])cube([5100+1,4924+1,4900+1]);
}
}

color([1,0,0]){
    translate([-100+1,-100+1,2200]){
        difference(){
            cube([5100,5100,2900]);
            translate([100,100,-100]){cube([5100,5100,2900]);}
            translate([-100,-100,100]){cube([5100,5100,2900]);}
        }
    }
}

$vpt=[3516,3604,737];
$vpr=[46.6,0,316.9];
$vpd=25000;