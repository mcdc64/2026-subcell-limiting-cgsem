n = 192;
Lx = 0.375;
Ly = 0.375;
L_inlet = 0.05;
h = 2*Lx/n;

//+ Define the geometry
Point(1) = {-Lx,-Ly,0.0,h};
Point(2) = {Lx,-Ly,0.0,h};
Point(3) = {Lx,-L_inlet,0.0,h};
Point(4) = {Lx,L_inlet,0.0,h};
Point(5) = {Lx,Ly,0.0,h};
Point(6) = {-Lx,Ly,0.0,h};
Point(7) = {-Lx,L_inlet,0.0,h};
Point(8) = {-Lx,-L_inlet,0.0,h};

Line(1) = {1,2};
Line(2) = {2,3};
Line(3) = {3,4};
Line(4) = {4,5};
Line(5) = {5,6};
Line(6) = {6,7};
Line(7) = {7,8};
Line(8) = {8,1};

Line(9) = {3,8};
Line(10)= {4,7};

Line Loop(1) = {1,2,9,8};
Line Loop(2) = {3,10,7,-9};

Plane Surface(1) = {1};

Curve Loop(4) = {7, -9, 3, 10};

Plane Surface(2) = {4};

Curve Loop(5) = {6, -10, 4, 5};

Plane Surface(3) = {5};

Transfinite Surface {1,2,3};
Recombine Surface {1,2,3};

Extrude {0, 0, 0.05} {
  Surface{1,2,3}; Layers{2}; Recombine;
}


//+ Set the output mesh file version
Mesh.MshFileVersion = 2.2;

//+ Options controlling mesh generation
Mesh.ElementOrder = 3;

Physical Surface("inlet", 1) = {41};
//+
Physical Surface("outlet", 2) = {63, 31, 75, 71, 19, 23, 49};
//+
Physical Surface("sidewalls", 3) = {54, 32, 76, 3, 2, 1};
//+
Physical Volume("domain", 4) = {2, 3, 1};

Mesh 3;

Periodic Surface {76} = {3} Translate {0, 0, 0.05};
Periodic Surface {54} = {2} Translate {0, 0, 0.05};
Periodic Surface {32} = {1} Translate {0, 0, 0.05};
