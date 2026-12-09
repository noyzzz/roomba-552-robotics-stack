/**
 iRobot 500/600 series top cover

 Modified by Dr. Orion Lawlor (lawlor@alaska.edu) to:
   - Translate comments and variable names to English
   - Add parameters for heights and thicknesses
   - Add lip around inside of handle
   - Add fillet (bevel) around inside and outside walls
   - Correct overall scaling to match real Roomba

 Derived from: Andreas Weidlinger (AndiTheBest)'s "iRobot Roomba 650 cover for Roowifi"
     http://www.thingiverse.com/thing:738942
   Creative Commons - Attribution - Share Alike
*/

$fn=100;

epsilon=0.1;  // avoid roundoff by shifting surfaces this far

/* // very slim version 
mainplateZ=0.8; // thickness of flat main plate
wallthickness=0.8; // millimeter thickness of upright sidewalls
wallfillet=1; // bevel on walls
*/

mainplateZ=1.2; // thickness of flat main plate
wallthickness=1.2; // millimeter thickness of upright sidewalls
wallfillet=1.5; // bevel on walls


wallheight=5; // millimeter height of big sidewalls, like handle
wallheightLO=4; // millimeter height of lower sidewalls, like perimeter

clearance=0.4; // space around perimeter

centerHoleID=147.2+2*clearance; // diameter of central hole
overallOD=294.5-2*clearance; // diameter of entire plate


form_mit_rand();



module form_mit_rand() {
	difference() {
		form();
		randdiff();
	}

	// Add retaining clips:
	rotate([0,0,35.5]) translate([(overallOD-5)/2,-2.5,0]) clip2();
	rotate([0,0,180-35.5]) translate([(overallOD-5)/2,-2.5,0]) clip2();
    
	rotate([0,0,180+38.3]) translate([(overallOD-5)/2,-2.5,0]) clip2();
	rotate([0,0,360-38.3]) translate([(overallOD-5)/2,-2.5,0]) clip2();

	// plates under grip hole (not needed)
	// translate([-20,100,0]) rotate([25,0,0]) cube([40,13,1]);
	// translate([-20,125,1]) rotate([155,0,0]) cube([40,13,1]);

}

module clip2() {
	cube([1.2,6,13]); // upright standoff
	translate([1,0,10]) rotate([0,-20,0]) cube([1,6,2.5]); //clip
}

module randdiff() {

}


module form() {
	difference() {
		union() {
			difference() {
				mainobj();
				translate([0,0,-1]) mainHoles();
			}
			handle(wallthickness);
		}
		translate([0,0,-epsilon]) handle(0.0);
	}


}

// Main body
module mainobj() {
	difference() {
		union() {
			cylinder(h=wallheightLO, r=overallOD/2); //main base plate
		}
		translate([0,0,mainplateZ]) difference() {
			intersection() {
				cylinder(h=wallheightLO, r=overallOD/2-wallthickness); // baseplate
				cylinder(h=wallheightLO-epsilon, r1=overallOD/2-wallthickness-wallfillet,r2=overallOD/2-wallthickness-wallfillet+wallheightLO); // outside bevel
			}
			union() {
				cylinder(h=wallheightLO, r=centerHoleID/2+wallthickness); // inside hole
				cylinder(h=wallheightLO, r1=centerHoleID/2+wallthickness+wallfillet, r2=centerHoleID/2+wallthickness-wallheightLO);
			}
		}
		// Back thumb hole
		translate([0,-140,-epsilon]) cylinder(h=10, r=40/2); 
		translate([17,-150,-epsilon]) cube([25,25,10]);
		translate([-42,-150,-epsilon]) cube([25,25,10]);
	}
		
	// Rounded back thumbholes
	thumbholeR=40/2;
	thumbholeY=-(overallOD/2-thumbholeR);
	rotate([0,0,16.3]) translate([0,thumbholeY,0]) cylinder(h=mainplateZ, r=thumbholeR);
	rotate([0,0,-16.3]) translate([0,thumbholeY,0]) cylinder(h=mainplateZ, r=thumbholeR);
}


module mainHoles() {
	cylinder(h=10, r=centerHoleID/2); //central hole


	// Front lighthouse clearance
	translate([0,160,0]) cylinder(h=10, r=60/2);

	// Cabling hole
	translate([-86,-10,0]) cylinder(r=9,h=10); // cube([20,20,10]);

	rotate([0,0,-20]) translate([120,-20,5]) rotate([0,180,70]) text();
    
	//lighteningHoles();
        
}

module lighteningHoles() {
    // Lightening holes, for a lower mass test print
    translate([110,0,0]) cylinder(r=30, h=10);
    rotate([0,0,-20]) translate([110,0,0]) cylinder(r=30, h=10);
    
    rotate([0,0,-55]) translate([110,0,0]) cylinder(r=30, h=10);
    rotate([0,0,-125]) translate([110,0,0]) cylinder(r=30, h=10);
    rotate([0,0,-145]) translate([110,0,0]) cylinder(r=30, h=10);
    
    rotate([0,0,40]) translate([110,0,0]) cylinder(r=30, h=10);
    rotate([0,0,60]) translate([110,0,0]) cylinder(r=30, h=10);
    
    rotate([0,0,120]) translate([110,0,0]) cylinder(r=30, h=10);
    rotate([0,0,140]) translate([110,0,0]) cylinder(r=30, h=10);
    rotate([0,0,174]) translate([115,0,0]) cylinder(r=20, h=10);
    
}



module text() {
	 //write("Robi",h=15,t=10);
    write("iRobot",h=15,t=10);
    //translate([11,-10,0]) write("ROOMBA",h=8,t=10);
}






module handle(growBy) {
   intersection() {
	translate([0,0,0]) difference() {
		handlePlus(growBy);
		handleMinus(growBy);
	}
    translate([0,200,-epsilon]) cylinder(r=184,h=10);
  }

    // Curved ends:
	rotate([0,0,25.0]) handleEnd(growBy);
	rotate([0,0,180-25.0]) handleEnd(growBy);
}

module handleEnd(growBy) {
    handleDel=113;
	translate([handleDel,0,0]) cylinder(h=wallheight-growBy,r=21/2+growBy);
}

module handlePlus(growBy) {
	cylinder(h=wallheight-growBy, r=(295-48)/2+growBy);
}

module handleMinus(growBy) {
	translate([0,0,-epsilon]) {
		cylinder(h=10+2*growBy, r=(295-48-42)/2-growBy);
	}
}