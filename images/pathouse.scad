/*
NOTES ABOUT THE HOUSE
the doors have windows to look through which also points out which side of the door will swing - the side with pointy end of the window swings around, the side with the wide end of the window is where the hinges are
both doors in the airlock swing into the airlock, not outside
the bathroom door swings out from the bathroom

NECESSITIES:
hygiene - there is a sink with its own internal 16L fresh and waste water storage tanks as well as a battery for its internal pump and heater. There is a toilet with a 163L waste storage tank. A bathtub is available but only as a spot where any amount of water spillage is safe, since it has no outlet and as such taking full baths would be really difficult - the sink is put next to the bath tub so that the tap may be turned around and used as a warm water source to clean yourself under.
sleep - a mattress is located on the top floor
light - supplied by portable battery-powered lamps, one such light is standing right next to the mattress 
air quality control - MISSING
temperature regulation - MISSING
first aid supplies - MISSING, or should I assume the inhabitant's implanted medisystem is going to be enough?
food and water storage - MISSING, just keep everything on the floor somewhere?
trash disposal - MISSING, just use trash bags?
interior pressure regulation - MISSING, also note on this, is it safe to use a pure oxygen 0.21bar atmosphere? Yes, it is already established that that is safe enough
airlock pressure regulation - provided by manually operated ball valves providing the ability to manually open a hole from the airlock to the outside, or to the inside of the house, which does not retain the air. A better solution may or may not be worth considering - the airlock room could have a battery-powered pump in it that compresses all the air into storage tanks, and releases the air into the room when represurization is needed - is that worth the added complexity? It is probably worth it if atmosphere uses nitrogen which is expensive, not worth it if it is just oxygen which is cheap

non-necessities
cooking - there is a battery-powered stove with 2 hot plates
networking - it is easy to get a network connection via infrared laser by mounting a network node right near the airlock door where it has a direct line of sight to the outside through both airlock door windows
*/

module pathouse_door(open=0,swingdirection=1){
    //open is the percentage of door's opening sequence completed, 0=closed 1=open, inbetween is in the middle of opening or closing
    //at open=0.5 the handle is moved fully up, above 0.5 the door angle changes, at open=1 the door is fully opened
    //swingdirection is either 1 or -1, alternatively something not zero less than 1 or more than -1 would limit the door's range of angles so that it opens to less than 90 degrees in that direction
rotate([0,0,90*swingdirection*min(1,max(0,2*open-1))]){
translate([0,-1000,0]){
    color([0.5,0.5,0.5]){
        difference(){
        translate([-10,0,0]){
            cube([75+20,1000,2000]);
        }
        //inner handle cavity
        hull(){
            translate([10,200,1000]){
                rotate([0,-90,0]){
                    cylinder(h=30,d=100);
                }
            }
            translate([10,700,1300]){
                rotate([0,-90,0]){
                    cylinder(h=30,d=100);
                }
            }
            translate([10,800,1200]){
                rotate([0,-90,0]){
                    cylinder(h=30,d=100);
                }
            }
            translate([10,800,800]){
                rotate([0,-90,0]){
                    cylinder(h=30,d=100);
                }
            }
            translate([10,700,700]){
                rotate([0,-90,0]){
                    cylinder(h=30,d=100);
                }
            }
        }
        //outer handle cavity
        hull(){
            translate([60,200,1000]){
                rotate([0,90,0]){
                    cylinder(h=30,d=100);
                }
            }
            translate([60,700,1300]){
                rotate([0,90,0]){
                    cylinder(h=30,d=100);
                }
            }
            translate([60,800,1200]){
                rotate([0,90,0]){
                    cylinder(h=30,d=100);
                }
            }
            translate([60,800,800]){
                rotate([0,90,0]){
                    cylinder(h=30,d=100);
                }
            }
            translate([60,700,700]){
                rotate([0,90,0]){
                    cylinder(h=30,d=100);
                }
            }
        }
        //viewing cavity hole
        hull(){
            translate([70,400,1000]){
                rotate([0,-90,0]){
                    cylinder(h=70,d=100);
                }
            }
            translate([70,600,1100]){
                rotate([0,-90,0]){
                    cylinder(h=70,d=100);
                }
            }
            translate([70,650,1050]){
                rotate([0,-90,0]){
                    cylinder(h=70,d=100);
                }
            }
            translate([70,650,950]){
                rotate([0,-90,0]){
                    cylinder(h=70,d=100);
                }
            }
            translate([70,600,900]){
                rotate([0,-90,0]){
                    cylinder(h=70,d=100);
                }
            }
        }
        }
        //inner handle
        translate([-15-10,200,1000]){
            rotate([0,90,0]){cylinder(d=30,h=40);}
            rotate([-90-30+(min(1,max(0,2*open))*60),0,0]){cylinder(d=30,h=600);}
            sphere(d=30);
        }
        //outer handle
        translate([60+25,200,1000]){
            rotate([0,-90,0]){cylinder(d=30,h=40);}
            rotate([-90-30+(min(1,max(0,2*open))*60),0,0]){cylinder(d=30,h=600);}
            sphere(d=30);
        }
    }
    //viewing pane
    color([0,0.5,0.5,0.5]){
    hull(){
        translate([50,400,1000]){
            rotate([0,-90,0]){
                cylinder(h=30,d=100);
            }
        }
        translate([50,600,1100]){
            rotate([0,-90,0]){
                cylinder(h=30,d=100);
            }
        }
        translate([50,650,1050]){
            rotate([0,-90,0]){
                cylinder(h=30,d=100);
            }
        }
        translate([50,650,950]){
            rotate([0,-90,0]){
                cylinder(h=30,d=100);
            }
        }
        translate([50,600,900]){
            rotate([0,-90,0]){
                cylinder(h=30,d=100);
            }
        }
    }
    }
}
}
}

module pathouse_toilet(){
        color([0.65,0.65,0.65]){
            difference(){
                cube([300,300,1200]);
                translate([150,150,1100]){cylinder(d1=30,d2=200,h=110);}
                translate([150,150,1000]){cylinder(d1=30,d2=30,h=110);}
            }//this puts a funnel in the top for refilling internal water storage
        }
        pos=[//pipe
            [300,150,150],
            [350,150,150],
            [400,150,200],
            [425,150,250],
            [425,150,350],
            [400,150,500],
            [390,150,700],
            [390,150,900]
        ];
        color([0.95,0.95,0.95]){
            for(i=[1:1:len(pos)-1]){
                hull(){
                    translate(pos[i-1]) sphere(d=30);
                    translate(pos[i]) sphere(d=30);
                }
            }
            difference(){//pee funnel
                translate([390,150,900]){cylinder(d1=30,d2=100,h=100);}
                translate([390,150,900]){cylinder(d1=20,d2=95,h=110);}
            }
        }
        //pee funnel holder
        color([0.65,0.65,0.65]){
            difference(){
                union(){
                    translate([300,50,950]){cube([100,200,30]);}
                    translate([400,150,950]){cylinder(d=200,h=30);}
                }
                translate([400,150,900]){cylinder(d1=40,d2=110,h=100);}
                translate([400,130,940]){cube([100,50,60]);}
            }
            //tap
            translate([300,135,1170]){cube([100,30,30]);}
            translate([400,150,1120]){cylinder(d=30,h=80);}
        }
        //storage tank - pill shape, radius 250mm, side length 500mm, gives volume 163.625L
        color([0.5,0.5,0.5]){
            hull(){
                translate([250,-400,300]) sphere(250);
                translate([250,-400-500,300]) sphere(250);
            }
            translate([0,-400,0]){cube([500,30,300]);}
            translate([0,-400-500,0]){cube([500,30,300]);}
            translate([250,-400+250-10,300]){rotate([-90,0,0])cylinder(h=40,d=40);}
        }
        pos2=[//pipe from toilet to storage tank
            [250,-120,300],
            [250,-100,300],
            [225,-80,200],
            [150,-20,150],
            [150,0,150]
        ];
        color([0.95,0.95,0.95]){
            for(i=[1:1:len(pos2)-1]){
                hull(){
                    translate(pos2[i-1]) sphere(d=30);
                    translate(pos2[i]) sphere(d=30);
                }
            }
        }
}

module pathouse_sink(){
    color([0.65,0.65,0.65]){
        difference(){
            cube([800,250,1000]);
            translate([10,-10,10]){cube([780,250,600]);}
            translate([10,10,700]){cube([300,230,500]);}
        }
    }
    color([0.95,0.95,0.95]){
        translate([30,10,10]){//16L waste water tank
            cube([200,200,400]);
            translate([100,100,400]){cylinder(d=20,h=200);}
        }
        translate([250,10,10]){//16L source water tank
            cube([200,200,400]);
            translate([100,100,400]){cylinder(d=20,h=200);}
        }
        translate([500,10,10]){//battery
            cube([220,220,520]);
            translate([110,160,520]){cylinder(d=40,h=80);}
        }
    }
    //screen
    translate([350,-1,700])color([0.15,0.15,0.15]){
        cube([400,1,250]);
    }
    //buttons
    color([0.95,0.95,0.95]){
        for(i=[0:100:300]){
            translate([400+i,60,1000]){cylinder(d=40,h=10);}
        }
    }
    //sink hose
    pos=[
        [550,200,1000],
        [550,200,1100],
        [525,200,1200],
        [475,200,1275],
        [450,200,1300],
        [400,200,1325],
        [325,200,1325],
        [275,200,1300],
        [250,200,1275],
        [225,200,1225]
    ];
    color([0.65,0.65,0.65]){
        for(i=[1:1:len(pos)-1]){
            hull(){
                translate(pos[i-1]){sphere(d=30);}
                translate(pos[i]){sphere(d=30);}
            }
        }
    }
}

module pathouse(doorstate=[0,0,1]){
//floor is at z=0, with corner exactly at x0y0
//doorstate [outer airlock, inner airlock, bathroom]

//outer 4 walls
color([0.5,0.5,0.5]){
    difference(){
        translate([-75,-75,-75]){
            cube([5000,5000,5000]);
        }
        cube([4850,4850,4850]);
        translate([4800,3850-100,100]){
            cube([200,1000,2000]);
        }
    }

    //internal airlock wall
    difference(){
        translate([2850-75,2850,0]){
            cube([75,2000,2200]);
        }
        //translate([2750,100,100]){
        //    cube([200,1000,2000]);
        //}//this is left over from when the door was in this wall and the airlock was 5m long
    }
}

//airlock doors
translate([4750,2800,100]){//inner door
    rotate([0,0,270]){scale([-1,1,1]){pathouse_door(swingdirection=-0.9,open=doorstate[1]);}}
}
translate([4850,4850-100,100]){//outer door
    pathouse_door(swingdirection=-0.9,open=doorstate[0]);
}
//both doors hinge inwards

//second floor
color([0.5,0.5,0.5]){
    difference(){
    translate([0,0,2200]){
        cube([4850,4850,75]);
    }
    translate([0,1000,2100]){
        cube([1000,2200,275]);
    }
    }


    //stairs
    //stepsize=300;
    stepsize=2275/7;//stair step size 325mm
    for(step=[stepsize-75:stepsize:2200]){
        translate([0,1000+step-stepsize*0.5,step]){
            cube([1000,stepsize,75]);
        }
        translate([0,1000+step-stepsize*0.5,step-stepsize]){
            cube([1000,75,stepsize]);
        }
    }

    //stairs wall
    difference(){
        union(){
            hull(){
                translate([1000,1075,0]){
                    cube([75,75,stepsize]);
                }
                translate([1000,3275-stepsize,2200-stepsize]){
                    cube([75,75,stepsize]);
                }
                translate([1000,3000,2200]){
                    cube([75,125,75]);
                }
                translate([1000,3000,0]){
                    cube([75,125,75]);
                }
            }
            //filling to fit with bathroom wall
            translate([1000,2800,0])cube([75,150,2200]);
        }
        translate([950,2800,0]){
            cube([200,1000,1875]);
        }
    }
    //bathroom wall
    difference(){
        translate([1000,2800,0])cube([3850,75,2200]);
        translate([1175,2750,100])cube([1000,175,2000]);
        translate([3750,2750,100])cube([1000,175,2000]);
    }
}
//bathroom door
translate([1175,2800,100]){
    rotate([0,0,90])pathouse_door(swingdirection=-1,open=doorstate[2]);
}

//bathtub / shower boundary
//REMOVED - having a tiny bathtub like this no longer makes sense after increasing the house to 5m
//make a proper bathtub with its own waste water container as its own module
//color([0.5,0.5,0.5]){
//    translate([2175,2850,0]){
//        cube([75,1000,600]);
//        //cube([600,75,600]);
//    }
//}
//bathtub polyethylene foam lining
//color([0.95,0.95,0.95]){
//    translate([2250,2875,0]){
//        difference(){
//        cube([525,975,610]);
//        translate([10,10,10])cube([505,955,610]);
//        }
//    }
//}

//sink
translate([1330,4500,0]){
    pathouse_sink();
}
//idea is that sink has a heater built in

translate([100,3000]) pathouse_toilet();

//mattress and pillows
color([0.8,0.8,0.8]){
translate([3800,2800,2275]){cube([1000,2000,200]);}
translate([3950,4300,2475]){cube([800,500,100]);}
translate([4300,4400,2575]){cube([300,300,100]);}
translate([4000,2850,2475]){rotate([0,0,-20]){cube([300,1500,200]);}}
}
//night lamp
translate([3700,4700,2275]){
    color([0.2,0.2,0.2])cylinder(d=80,h=30);
    translate([0,0,10])color([1,0.8,0])cylinder(d=60,h=160);
    translate([0,0,160])color([0.2,0.2,0.2])cylinder(d=80,h=30);
}

//stove
translate([4450,0200,0]){
    color([0.65,0.65,0.65]){
        difference(){
            cube([250,500,1000]);
            translate([-10,10,10]){cube([250,480,640]);}
        }
    }
    color([0.95,0.95,0.95]){
        translate([10,90,10]){cube([220,320,520]);}
        translate([120,250,530]){cylinder(d=40,h=120);}
    }
    translate([125,125,1000])color([0.25,0.25,0.25]){cylinder(d=200,h=10);}
    translate([125,375,1000])color([0.25,0.25,0.25]){cylinder(d=200,h=10);}
    translate([-1,50,700])color([0.15,0.15,0.15]){cube([1,400,250]);}
}

}//end of pathouse module


/*
//1m reference cube
translate([1700,2750,2275]){
    color([0,1,0,0.5]){
        cube(1000);
    }
}
*/
/*
//human simulant
translate([2300,3000,0]){
    color([0,0,1,0.5]){
        cube([450,200,1800]);
    }
}
*/



$vpt=[2500,2500,2500];
$vpr=[55,0,360*$t];
$vpd=2.1e4;

//half-cut viewing
/*
difference(){
    pathouse();
    translate($vpt){
        rotate($vpr){
            translate([0,0,$vpd]){
                cube(2*$vpd,center=true);
            }
        }
    }
}
*/
/*
#intersection(){
    pathouse();
    translate($vpt){
        rotate($vpr){
            translate([0,0,$vpd]){
                cube(2*$vpd,center=true);
            }
        }
    }
}
*/

//for a render:
translate([75,75,75]){
    intersection(){
        pathouse([1.2*sin(260*$t),1.2*sin(260*$t),1.2*sin(260*$t)]);
        //pathouse();
        translate($vpt){
            rotate($vpr){
                translate([0,0,-$vpd]){
                    cube(1.98*$vpd,center=true);
                }
            }
        }
    }
}

//door preview
//translate([0,-1000,0]){pathouse_door(open=1);}