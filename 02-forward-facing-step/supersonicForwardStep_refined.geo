// Woodward-Colella Mach 3 forward-facing step channel: uniform hex mesh for 2.5D runs.

SetFactory("Built-in");
Mesh.MshFileVersion = 2.2;
Geometry.Tolerance=1e-15;
Mesh.ElementOrder = 3;

// x-y plane (z = 0):
//
//   (0,1) 7 ------------------ 6 ------------------------------------------ 5 (3,1)
//         |                    |                                            |
//         |     Block B        |                 Block C                    |
//         |                    |                                            |
// (0,0.2) 8 ------------------ 3 (0.6,0.2) -------------------------------- 4 (3,0.2)
//         |     Block A        |
//   (0,0) 1 ------------------ 2 (0.6,0)

// Cells per unit length (h = 1/n). Must be a multiple of 5 so that the step
// corner (0.6, 0.2) lies on a grid node.
n = 105;

// Spanwise direction: nz layers of thickness h, so the cells are cubes
nz = 2;
Lz = nz / n; 

// Geometry
x_step = 0.6;  // x position of the step face
y_step = 0.2;  // step height
x_max  = 3.0;  // channel length
y_max  = 1.0;  // channel height

// Number of cells along each block edge
n_x_inflow = 3 * n / 5;    // [0, 0.6]   -> 48 cells for n = 80
n_x_step   = 12 * n / 5;   // [0.6, 3]   -> 192
n_y_low    = n / 5;        // [0, 0.2]   -> 16
n_y_high   = 4 * n / 5;    // [0.2, 1]   -> 64


// Points (the characteristic length is unused: all lines are transfinite)
Point(1) = {0,      0,      0};
Point(2) = {x_step, 0,      0};
Point(3) = {x_step, y_step, 0};   // step corner
Point(4) = {x_max,  y_step, 0};
Point(5) = {x_max,  y_max,  0};
Point(6) = {x_step, y_max,  0};
Point(7) = {0,      y_max,  0};
Point(8) = {0,      y_step, 0};

// Boundary lines, counter-clockwise around the domain
Line(1) = {1, 2};   // floor upstream of the step
Line(2) = {2, 3};   // step front face
Line(3) = {3, 4};   // step top
Line(4) = {4, 5};   // outflow
Line(5) = {5, 6};   // top wall, above the step
Line(6) = {6, 7};   // top wall, upstream
Line(7) = {7, 8};   // inflow, upper part
Line(8) = {8, 1};   // inflow, lower part

// Interior block interfaces
Line(9)  = {8, 3};  // y = 0.2, between blocks A and B
Line(10) = {3, 6};  // x = 0.6, between blocks B and C

// Blocks (each loop is counter-clockwise)
Curve Loop(1) = {1, 2, -9, 8};
Plane Surface(1) = {1};             // A: [0, 0.6] x [0, 0.2]
Curve Loop(2) = {9, 10, 6, 7};
Plane Surface(2) = {2};             // B: [0, 0.6] x [0.2, 1]
Curve Loop(3) = {3, 4, 5, -10};
Plane Surface(3) = {3};             // C: [0.6, 3] x [0.2, 1]

Transfinite Curve{1, 9, 6} = n_x_inflow + 1;
Transfinite Curve{3, 5}    = n_x_step + 1;
Transfinite Curve{2, 8}    = n_y_low + 1;
Transfinite Curve{7, 10, 4} = n_y_high + 1;

Transfinite Surface{1, 2, 3};
Recombine Surface{1, 2, 3};       

exA[] = Extrude {0, 0, Lz} { Surface{1}; Layers{nz}; Recombine; };
exB[] = Extrude {0, 0, Lz} { Surface{2}; Layers{nz}; Recombine; };
exC[] = Extrude {0, 0, Lz} { Surface{3}; Layers{nz}; Recombine; };

///////////////////////////////////////////////////////////////////////////////
// Physical groups. Boundary names as in the .inp mesh and the Trixi elixir;
// the extruded boundary faces are picked out by their location.
eps = 1e-6;
left[]       = Surface In BoundingBox {-eps,          -eps,          -eps, eps,           y_max + eps,  Lz + eps};
right[]      = Surface In BoundingBox {x_max - eps,   y_step - eps,  -eps, x_max + eps,   y_max + eps,  Lz + eps};
bottom[]     = Surface In BoundingBox {-eps,          -eps,          -eps, x_step + eps,  eps,          Lz + eps};
step_front[] = Surface In BoundingBox {x_step - eps,  -eps,          -eps, x_step + eps,  y_step + eps, Lz + eps};
step_top[]   = Surface In BoundingBox {x_step - eps,  y_step - eps,  -eps, x_max + eps,   y_step + eps, Lz + eps};
top[]        = Surface In BoundingBox {-eps,          y_max - eps,   -eps, x_max + eps,   y_max + eps,  Lz + eps};

Coherence;
Mesh 3;

Physical Surface("Left",1)       = {left[]};
Physical Surface("Right",2)      = {right[]};
Physical Surface("Bottom",3)     = {bottom[]};
Physical Surface("Step_Front",4) = {step_front[]};
Physical Surface("Step_Top",5)   = {step_top[]};
Physical Surface("Top",6)        = {top[]};
Physical Surface("Periodic_Zmin",7) = {1,exA[0], 2,exB[0], 3,exC[0]};
// Physical Surface("Periodic_Zmax",8) = {exA[0], exB[0], exC[0]};
Physical Volume("Fluid",9)       = {exA[1], exB[1], exC[1]};

Periodic Surface{exA[0], exB[0], exC[0]} = {1, 2, 3} Translate {0, 0, Lz};

