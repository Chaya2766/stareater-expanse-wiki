use <pathouse.scad>


intersection(){
translate([75,75,75]){pathouse([0,0,1]);}
translate([76,-1,-1])cube([5100+1,4924+1,2100+1]);
}

color([1,0,0]){
    translate([-100+1,2851,0]){
        difference(){
            cube([3050,2400,2400]);
            translate([-100,-100,-100]){cube([3250,2300,2300]);}
            translate([-100,100,100]){cube([3050,2400,2400]);}
            translate([-100,-100,100]){cube([1450,2400,2400]);}
        }
    }
    translate([-100+1,1001,0]){
        difference(){
            cube([1450,4200,2400]);
            translate([100,-100,-100]){cube([1650,4400,2300]);}
            translate([-100,100,100]){cube([1450,4400,2400]);}
            translate([100,1950,100]){cube([1450,2400,2400]);}
        }
    }
}

$vpt=[1965,2340,-252];
$vpr=[46.6,0,204.2];
$vpd=15000;