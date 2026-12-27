use <pathouse.scad>


intersection(){
translate([75,75,75]){pathouse([0,0,1]);}
translate([-1,-1,-1])cube([5100+1,4924+1,2100+1]);
}

color([1,0,0]){
    translate([2950,3000,100]){
        difference(){
            cube([1950,1900,2000]);
            translate([-100,-100,-100]){cube([2150,1800,1900]);}
            translate([100,100,100]){cube([1750,1900,2000]);}
        }
    }
}

$vpt=[4614,2951,-600];
$vpr=[35.4,0,216.1];
$vpd=11409.5;