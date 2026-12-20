module hab(r=500,h=5000){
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

show_transport=true;

rotate([0,90,0]){
    if(show_transport){
        %color([0.5,0.5,0.5,0.6]){hab();}
        color([1,0,0]){
            for(z=[500:(4000-1000)/3:4500]){
                translate([0,0,z]){band(r=500,t=40);}
            }
            for(a=[360/45:360/3:360]){
                rotate([0,0,a]){
                    translate([480,-20,500]){cube([40,40,4000]);}
                }
            }
        }
    } else {
        color([0.5,0.5,0.5,1]){hab();}
    }
    %color([0.5,0.5,0.5,1]){
        translate([0,1200,0]){
            hab();
        }
        translate([0,-50,-50]){
            cube([50,1300,50]);//linking bar
            
        //    //mirror struts
        //    rotate([-90-45,0,0]){cube([50,4450,50]);}
        //    rotate([-90,51,0]){cube([50,4900,50]);}
        //    rotate([-90,-51,0]){cube([50,4900,50]);}
        }
        //translate([0,1200,-50]){
        //    //mirror struts
        //    rotate([-90+45,0,0]){cube([50,4450,50]);}
        //    rotate([-90,51,0]){cube([50,4900,50]);}
        //    rotate([-90,-51,0]){cube([50,4900,50]);}
        //}
        //translate([0,600,-000]){//mirror
        //    difference(){
        //    sphere(r=5000);
        //    sphere(r=4995);
        //    translate([0,0,1900]){cube(10000,true);}
        //    }
        //}
        translate([0,-50,5000]){
            cube([50,1300,50]);
        }
        translate([0,600,-100]){
            cylinder(h=50,r=500);//solar collector or microwave receiver
        }
    }
}

$vpt=[2393,949.5,-558.6];
$vpr=[57.8,0,67.7];
$vpd=9863;