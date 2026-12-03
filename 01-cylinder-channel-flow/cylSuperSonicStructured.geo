SetFactory("Built-in");
Mesh.MshFileVersion = 2.2;
Geometry.Tolerance=1e-15;
Mesh.ElementOrder = 4;

D = 0.5;
R = D/2.0;
cc = Sqrt(2.0)/2.0;

Lx_u = 0.75;
Lx_d = 4.0;
H = 1.0;

Rout = 0.5;

Point(1) = {0, 0, 0, 1.0};

Point(2) = {R*cc, R*cc, 0, 1.0};
Point(3) = {-R*cc, R*cc, 0, 1.0};
Point(4) = {-R*cc, -R*cc, 0, 1.0};
Point(5) = {R*cc, -R*cc, 0, 1.0};

Point(6) = {Rout*cc, Rout*cc, 0, 1.0};
Point(7) = {-Rout*cc, Rout*cc, 0, 1.0};
Point(8) = {-Rout*cc, -Rout*cc, 0, 1.0};
Point(9) = {Rout*cc, -Rout*cc, 0, 1.0};

Point(10) = {-Lx_u, -H, 0, 1.0};
Point(11) = {-Lx_u, H, 0, 1.0};
Point(12) = {Lx_d, H, 0, 1.0};
Point(13) = {Lx_d, -H, 0, 1.0};

Point(14) = {-Lx_u, -Rout*cc, 0, 1.0};
Point(15) = {-Lx_u, Rout*cc, 0, 1.0};
Point(16) = {Lx_d, -Rout*cc, 0, 1.0};
Point(17) = {Lx_d, Rout*cc, 0, 1.0};

Point(18) = {Rout*cc, -H, 0, 1.0};
Point(19) = {-Rout*cc, H, 0, 1.0};
Point(20) = {-Rout*cc, -H, 0, 1.0};
Point(21) = {Rout*cc, H, 0, 1.0};


// cylinder
Circle(1) = {4, 1, 3};
Circle(2) = {3, 1, 2};
Circle(3) = {2, 1, 5};
Circle(4) = {5, 1, 4};

// cylinder outer
Circle(5) = {8, 1, 7};
Circle(6) = {7, 1, 6};
Circle(7) = {6, 1, 9};
Circle(8) = {9, 1, 8};

Line(9) = {7, 19};
Line(10) = {6, 21};
Line(11) = {17, 12};
Line(12) = {16, 17};
Line(13) = {13, 16};
Line(14) = {18, 9};
Line(15) = {20, 8};
Line(16) = {10, 14};
Line(17) = {14, 15};
Line(18) = {15, 11};
Line(19) = {10, 20};
Line(20) = {20, 18};
Line(21) = {18, 13};
Line(22) = {14, 8};
Line(23) = {9, 16};
Line(24) = {15, 7};
Line(25) = {6, 17};
Line(26) = {11, 19};
Line(27) = {19, 21};
Line(28) = {21, 12};
Line(29) = {8, 4};
Line(30) = {7, 3};
Line(31) = {6, 2};
Line(32) = {9, 5};

Curve Loop(1) = {18, 26, -9, -24};
Plane Surface(1) = {1};
Curve Loop(2) = {9, 27, -10, -6};
Plane Surface(2) = {2};
Curve Loop(3) = {10, 28, -11, -25};
Plane Surface(3) = {3};
Curve Loop(4) = {25, -12, -23, -7};
Plane Surface(4) = {4};
Curve Loop(5) = {23, -13, -21, 14};
Plane Surface(5) = {5};
Curve Loop(6) = {14, 8, -15, 20};
Plane Surface(6) = {6};
Curve Loop(7) = {15, -22, -16, 19};
Plane Surface(7) = {7};
Curve Loop(8) = {22, 5, -24, -17};
Plane Surface(8) = {8};
Curve Loop(9) = {30, 2, -31, -6};
Plane Surface(9) = {9};
Curve Loop(10) = {31, 3, -32, -7};
Plane Surface(10) = {10};
Curve Loop(11) = {32, 4, -29, -8};
Plane Surface(11) = {11};
Curve Loop(12) = {29, 1, -30, -5};
Plane Surface(12) = {12};

c = 3.0;

Hc = 2.0*Rout*cc;
Ho = H - Hc/2.0;

Lu = Lx_u - Hc/2.0;
Ld = Lx_d - Hc/2.0;

rho = 10.0/Hc; // point density

Ny = 2.0*Round(1.0*rho * Ho * c / 2.0);
Nx_u = 2.0*Round(1.0*rho * Lu * c / 2.0);
Nx_d = 2.0*Round(1.0*rho * Ld * c / 2.0);

Nth = 2.0*Round(rho * Hc * c / 2.0);
Nr = 0.5*Nth;

Nlayers = 2; 
thickness = Nlayers /(rho * c); // thickness of the extruded volume

Transfinite Curve {18, 9, 10, 11} = Ny Using Progression 1;
Transfinite Curve {16, 15, 14, 13} = Ny Using Progression 1;

Transfinite Curve {26, 24, 22, 19} = Nx_u Using Progression 1;
Transfinite Curve {28, 25, 23, 21} = Nx_d Using Progression 1;

Transfinite Curve {2, 6, 27} = Nth Using Progression 1;
Transfinite Curve {3, 7, 12} = Nth Using Progression 1;
Transfinite Curve {4, 8, 20} = Nth Using Progression 1;
Transfinite Curve {1, 5, 17} = Nth Using Progression 1;

Transfinite Curve {30} = Nr Using Progression 1;
Transfinite Curve {31} = Nr Using Progression 1;
Transfinite Curve {32} = Nr Using Progression 1;
Transfinite Curve {29} = Nr Using Progression 1;

Recombine Surface {1, 2, 3, 8, 12, 9, 10, 11, 4, 7, 6, 5};
Transfinite Surface {:};

Extrude {0, 0, thickness} {
  Surface{:}; Layers{Nlayers}; Recombine;
}

Physical Surface("cyl_wall", 1) = {287, 221, 243, 265};
Physical Surface("inlet", 2) = {41, 207, 181};
Physical Surface("outlet", 3) = {93, 111, 133};
Physical Surface("topbottom", 4) = {45, 67, 89, 185, 163, 137};
Physical Surface("sidewalls", 5) = {1, 54, 2, 76, 3, 98, 8, 208, 7, 186, 6, 164, 5, 142, 4, 120, 12, 296, 9, 230, 10, 252, 11, 274};
Physical Volume("domain", 297) = {1, 8, 7, 6, 11, 12, 9, 10, 2, 3, 4, 5};

Coherence;
Mesh 3;

Periodic Surface{54} = {1} Translate {0,0,thickness};
Periodic Surface{76} = {2} Translate {0,0,thickness};
Periodic Surface{98} = {3} Translate {0,0,thickness};
Periodic Surface{208} = {8} Translate {0,0,thickness};
Periodic Surface{186} = {7} Translate {0,0,thickness};
Periodic Surface{164} = {6} Translate {0,0,thickness};
Periodic Surface{142} = {5} Translate {0,0,thickness};
Periodic Surface{120} = {4} Translate {0,0,thickness};
Periodic Surface{296} = {12} Translate {0,0,thickness};
Periodic Surface{230} = {9} Translate {0,0,thickness};
Periodic Surface{252} = {10} Translate {0,0,thickness};
Periodic Surface{274} = {11} Translate {0,0,thickness};
