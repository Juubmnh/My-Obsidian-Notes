(* ::Package:: *)

(* ::Package:: *)
(* AnalyticGeo . wl \[LongDash] 2D/3D \:89e3\:6790\:51e0\:4f55\:3001\:5c04\:5f71\:51e0\:4f55\:4e0e\:5706\:9525\:66f2\:7ebf\:5de5\:5177\:5e93 *)


BeginPackage["AnalyticGeo`"];

(* ========================================================================== *)
(* \:76f4\:7ebf\:6784\:9020\:3001\:5206\:70b9\:4e0e 2D \:5173\:7cfb                                                            *)
(* ========================================================================== *)
NormalizeLine2D::usage =
  "NormalizeLine2D[{a, b, c}] normalizes a 2D general line so (a, b) has unit norm or canonical sign.";
LineFromPointSlope2D::usage =
  "LineFromPointSlope2D[{x0, y0}, k] returns general {a, b, c} for y - y0 = k(x - x0).";
LineFromSlopeIntercept2D::usage =
  "LineFromSlopeIntercept2D[k, b] returns general {a, b, c} for y = k x + b.";
LineFromIntercepts2D::usage =
  "LineFromIntercepts2D[aInt, bInt] returns general {a, b, c} for x/aInt + y/bInt = 1.";
LineFromTwoPoints2D::usage =
  "LineFromTwoPoints2D[p1, p2] returns general {a, b, c} through p1 and p2.";
LineThroughPoints2D::usage =
  "LineThroughPoints2D[p1, p2] returns normalized general {a, b, c} or $Failed.";
LineIntersection2D::usage =
  "LineIntersection2D[{a1, b1, c1}, {a2, b2, c2}] returns {x, y} or $Failed.";
LineAngle2D::usage =
  "LineAngle2D[l1, l2] returns acute angle in [0, Pi/2].";
LineParallelQ2D::usage =
  "LineParallelQ2D[l1, l2] returns True if parallel or coincident.";
LinePerpendicularQ2D::usage =
  "LinePerpendicularQ2D[l1, l2] returns True if perpendicular.";
LineThroughPointAtAngle2D::usage =
  "LineThroughPointAtAngle2D[p, lineABC, alpha] returns general {a, b, c} through p rotated by directed angle alpha from lineABC.";
ParallelLineThroughPoint2D::usage =
  "ParallelLineThroughPoint2D[p, lineABC] returns general {a, b, c} through p parallel to lineABC.";
PerpendicularLineThroughPoint2D::usage =
  "PerpendicularLineThroughPoint2D[p, lineABC] returns general {a, b, c} through p perpendicular to lineABC.";
PointLineDistance2D::usage =
  "PointLineDistance2D[p, {a, b, c}] returns Euclidean distance from 2D point to line.";
SignedPointLineDistance2D::usage =
  "SignedPointLineDistance2D[p, {a, b, c}] returns signed distance (a x + b y + c)/Sqrt[a^2 + b^2].";
ParallelLineDistance2D::usage =
  "ParallelLineDistance2D[{a, b, c1}, {a, b, c2}] returns distance between two parallel 2D lines, or $Failed if not parallel.";
FootOfPerpendicular2D::usage =
  "FootOfPerpendicular2D[p, {a, b, c}] returns foot of perpendicular on a 2D line.";
ReflectPoint2D::usage =
  "ReflectPoint2D[p, {a, b, c}] reflects a 2D point across a line.";
SectionPoint2D::usage =
  "SectionPoint2D[p1, p2, lambda] returns point dividing p1->p2 in ratio (p1 - p)/(p - p2) = lambda.";
PerpendicularBisector2D::usage =
  "PerpendicularBisector2D[p1, p2] returns general {a, b, c} of perpendicular bisector.";
AngleBisectors2D::usage =
  "AngleBisectors2D[l1, l2] returns {bisector1, bisector2} as general lines.";
SegmentLength2D::usage =
  "SegmentLength2D[p1, p2] returns Euclidean distance between two 2D points.";
SegmentMidpoint2D::usage =
  "SegmentMidpoint2D[p1, p2] returns midpoint of two 2D points.";
PointToSegmentDistance2D::usage =
  "PointToSegmentDistance2D[p, a, b] returns shortest distance from point to segment.";
TriangleArea2D::usage =
  "TriangleArea2D[p1, p2, p3] returns signed area of 2D triangle.";
TriangleCenters2D::usage =
  "TriangleCenters2D[a, b, c] returns <|\"Centroid\"->..., \"Circumcenter\"->..., \"Incenter\"->..., \"Orthocenter\"->...|>.";

(* ========================================================================== *)
(* \:5c04\:5f71\:51e0\:4f55\:ff1a\:4ea4\:6bd4\:3001\:8c03\:548c\:5171\:8f6d\:4e0e\:5bf9\:5408                                                            *)
(* ========================================================================== *)
CrossRatio::usage =
  "CrossRatio[a, b, c, d] computes cross ratio ((c - a)/(c - b)) / ((d - a)/(d - b)) for 1D/complex or projective lines.";
HarmonicConjugate::usage =
  "HarmonicConjugate[a, b, c] returns harmonic conjugate d such that CrossRatio[a, b, c, d] == -1.";
InvolutionMatrix::usage =
  "InvolutionMatrix[p1, p2] or InvolutionMatrix[{a, b, c, d}] builds 2x2 projective involution matrix.";
InvolutionMap::usage =
  "InvolutionMap[mat2, {u, v}] applies projective involution to homogeneous coordinate {u, v}.";
InvolutionFixedPoints::usage =
  "InvolutionFixedPoints[mat2] returns homogeneous fixed points of a 2x2 involution.";
InvolutionQ::usage =
  "InvolutionQ[mat2] returns True if mat2^2 is a scalar multiple of the identity matrix.";

(* ========================================================================== *)
(* 2D \:5706\:4e0e\:5706\:9525\:66f2\:7ebf\:ff08\:6807\:51c6\:65b9\:7a0b\:3001\:5b9a\:4e49\:3001\:51c6\:7ebf\:3001\:914d\:6781\:4e0e\:5bf9\:5076\:ff09                                                            *)
(* ========================================================================== *)
CircleLineRelation::usage =
  "CircleLineRelation[c, r, line] returns \"Disjoint\", \"Tangent\", or \"Secant\".";
CircleCircleRelation::usage =
  "CircleCircleRelation[c1, r1, c2, r2] classifies two 2D circles.";
CircleLineIntersections::usage =
  "CircleLineIntersections[c, r, line] returns intersection points list.";
CircleCircleIntersections::usage =
  "CircleCircleIntersections[c1, r1, c2, r2] returns intersection points or \"Coincident\".";
CircleTangentLineAtPoint::usage =
  "CircleTangentLineAtPoint[c, r, p] returns tangent {a, b, c} or $Failed.";
CirclePowerOfPoint::usage =
  "CirclePowerOfPoint[c, r, p] returns |p - c|^2 - r^2.";
RadicalAxis::usage =
  "RadicalAxis[c1, r1, c2, r2] returns radical axis {a, b, c} of two circles.";

CircleStandardEquation::usage =
  "CircleStandardEquation[{cx, cy}, r] returns (x - cx)^2 + (y - cy)^2 == r^2.";
EllipseStandardEquation::usage =
  "EllipseStandardEquation[{cx, cy}, a, b] returns standard ellipse equation.";
HyperbolaStandardEquation::usage =
  "HyperbolaStandardEquation[{cx, cy}, a, b, axis] returns standard hyperbola equation.";
ParabolaStandardEquation::usage =
  "ParabolaStandardEquation[{vx, vy}, p, axis] returns standard parabola equation.";

ConicFocusDirectrixDefinition::usage =
  "ConicFocusDirectrixDefinition[focus, directrixABC, e] returns focal-directrix locus equation.";
ConicFocalDistanceDefinition::usage =
  "ConicFocalDistanceDefinition[f1, f2, sumOrDiff, kind] returns sum/difference-of-distances locus equation.";
ConicBifocalDefinition::usage =
  "ConicBifocalDefinition[f1, f2, kConst] returns locus equation for |PF1| * |PF2| == kConst.";
ConicDirectrix::usage =
  "ConicDirectrix[kind, params, side] returns directrix line {a, b, c} or equation.";
ConicLatusRectum::usage =
  "ConicLatusRectum[kind, params] returns latus rectum length 2 p.";
ConicFocalParameter::usage =
  "ConicFocalParameter[kind, params] returns semi-latus rectum p.";
ConicTangentAtPoint::usage =
  "ConicTangentAtPoint[conic, {x0, y0}] returns tangent line {a, b, c} or equation.";

ConicParametric::usage =
  "ConicParametric[kind, params, t] returns {x(t), y(t)} for Circle, Ellipse, Hyperbola, or Parabola.";
ConicFocalRadius::usage =
  "ConicFocalRadius[p, e, theta] returns p/(1 - e Cos[theta]).";
ConicMatrix::usage =
  "ConicMatrix[{A, B, C, D, E, F}] builds symmetric 3x3 matrix for A x^2 + B x y + C y^2 + D x + E y + F = 0.";
ConicPolarLine::usage =
  "ConicPolarLine[mat3, {x0, y0}] returns polar line coefficients {a, b, c}.";
ConicPolarPoint::usage =
  "ConicPolarPoint[mat3, {a, b, c}] returns Cartesian pole or homogeneous coordinates.";
ConicDualEquation::usage =
  "ConicDualEquation[mat3, {u, v, w}] returns projective dual equation l^T M^-1 l == 0.";

LinePencil::usage =
  "LinePencil[line1, line2, t] returns <|\"Parameter\" -> t, \"Equation\" -> ..., \"Coefficients\" -> ...|>.";
ConicPencil::usage =
  "ConicPencil[conic1, conic2, k] returns <|\"Parameter\" -> k, \"Polynomial\" -> ..., \"Equation\" -> ...|>.";

(* ========================================================================== *)
(* \:8054\:7acb\:6d88\:5143\:3001\:97e6\:8fbe\:5b9a\:7406\:4e0e\:5f26\:957f                                                            *)
(* ========================================================================== *)
LineConicEliminate::usage =
  "LineConicEliminate[lineABC, conic, var] eliminates the other variable to yield a polynomial.";
LineConicVieta::usage =
  "LineConicVieta[lineABC, conic, var] returns an association with Equation, Discriminant, Sum, and Product.";
SymmetricToVieta::usage =
  "SymmetricToVieta[expr, {x1, x2}, {sVar, pVar}] rewrites symmetric expressions in terms of sum and product.";
ChordLengthLineConic::usage =
  "ChordLengthLineConic[lineABC, conic] returns chord length for a line intersecting a conic.";

(* ========================================================================== *)
(* \:975e\:6b27\:6c0f\:5750\:6807\:7cfb                                                            *)
(* ========================================================================== *)
SetNonEuclideanBasis::usage =
  "SetNonEuclideanBasis[len1, len2, angle] sets global basis lengths and angle, returning the Gram matrix.";
NonEuclideanGramMatrix::usage =
  "NonEuclideanGramMatrix[] returns the current 2x2 Gram matrix G.";
NonEuclideanLineParam::usage =
  "NonEuclideanLineParam[pA, pB, lambda] returns lambda pA + (1 - lambda) pB.";
NonEuclideanLineIntersection::usage =
  "NonEuclideanLineIntersection[line1, line2] solves intersection using distinct parameters.";
NonEuclideanDot::usage =
  "NonEuclideanDot[u, v] computes u . G . v.";
NonEuclideanNorm::usage =
  "NonEuclideanNorm[v] computes Sqrt[v . G . v].";
NonEuclideanAngle::usage =
  "NonEuclideanAngle[u, v] computes angle under the Gram metric.";
NonEuclideanPolarizationIdentity::usage =
  "NonEuclideanPolarizationIdentity[u, v] returns <|\"Dot\" -> ..., \"Identity\" -> ...|>.";
NonEuclideanPointLineDistance::usage =
  "NonEuclideanPointLineDistance[p, lineParam] computes distance from p to vector-parametric line under G.";
NonEuclideanParallelLineDistance::usage =
  "NonEuclideanParallelLineDistance[line1, line2] computes distance between parallel vector-parametric lines under G.";

(* ========================================================================== *)
(* 3D \:51e0\:4f55                                                            *)
(* ========================================================================== *)
PointPlaneDistance3D::usage =
  "PointPlaneDistance3D[p, pl] returns distance from 3D point to plane.";
PointLineDistance3D::usage =
  "PointLineDistance3D[p, line] returns distance from 3D point to line.";
LineIntersection3D::usage =
  "LineIntersection3D[l1, l2] returns intersection, {\"Coincident\", p}, or $Failed.";
LineLineDistance3D::usage =
  "LineLineDistance3D[l1, l2] returns shortest distance between two 3D lines.";
FootOfPerpendicularLine3D::usage =
  "FootOfPerpendicularLine3D[p, line] returns orthogonal projection of p onto line.";
ReflectPointLine3D::usage =
  "ReflectPointLine3D[p, line] reflects 3D point across line.";
FootOfPerpendicularPlane3D::usage =
  "FootOfPerpendicularPlane3D[p, pl] returns orthogonal projection of p onto plane.";
ReflectPointPlane3D::usage =
  "ReflectPointPlane3D[p, pl] reflects 3D point across plane.";
LinePlaneIntersection3D::usage =
  "LinePlaneIntersection3D[line, pl] returns point, \"Contained\", or $Failed.";
PlanePlaneIntersectionLine3D::usage =
  "PlanePlaneIntersectionLine3D[pl1, pl2] returns {p0, v}, \"Coincident\", or $Failed.";
PlaneThroughPoints3D::usage =
  "PlaneThroughPoints3D[p1, p2, p3] returns plane {a, b, c, d} or $Failed.";
AngleBetweenLines3D::usage =
  "AngleBetweenLines3D[v1, v2] returns angle in [0, Pi/2].";
AngleBetweenPlanes3D::usage =
  "AngleBetweenPlanes3D[pl1, pl2] returns dihedral angle in [0, Pi/2].";
AngleLinePlane3D::usage =
  "AngleLinePlane3D[v, pl] returns acute angle in [0, Pi/2].";
SphereLineRelation3D::usage =
  "SphereLineRelation3D[c, r, line] returns \"Disjoint\", \"Tangent\", or \"Secant\".";
SphereSphereRelation3D::usage =
  "SphereSphereRelation3D[c1, r1, c2, r2] classifies two 3D spheres.";
SpherePlaneRelation3D::usage =
  "SpherePlaneRelation3D[c, r, pl] returns \"Disjoint\", \"Tangent\", or \"Secant\".";
SphereTangentPlaneAtPoint3D::usage =
  "SphereTangentPlaneAtPoint3D[c, r, p] returns tangent plane {a, b, c, d} or $Failed.";
TetrahedronVolume3D::usage =
  "TetrahedronVolume3D[a, b, c, d] returns unsigned volume of tetrahedron.";

(* ========================================================================== *)
(* \:7edf\:4e00\:7ed8\:56fe\:9002\:914d                                                            *)
(* ========================================================================== *)
GeometryGraphics2D::usage =
  "GeometryGraphics2D[items, opts] renders 2D lines, pencils, conics, parametric lines, and points with optional BasisTransform.";

GeometryGraphics3D::usage =
  "GeometryGraphics3D[items, opts] renders 3D points, segments, implicit surfaces, InfiniteLine, and Plane objects.";

Begin["`Private`"];

$tol = 10^-12;

(* \:6821\:9a8c\:8c13\:8bcd *)
validLineQ[{a_, b_, c_}] := NumericQ[a] && NumericQ[b] && (a^2 + b^2 > 0);
validPoint2DQ[p_List] := Length[p] == 2 && AllTrue[p, NumericQ];
validPoint3DQ[p_List] := Length[p] == 3 && AllTrue[p, NumericQ];
validVec3DQ[v_List] := Length[v] == 3 && AllTrue[v, NumericQ] && (v . v > 0);
validPlane3DQ[pl_List] := Length[pl] == 4 && AllTrue[pl, NumericQ] && (pl[[1 ;; 3]] . pl[[1 ;; 3]] > 0);

point2DQ[obj_] := VectorQ[obj, NumericQ] && Length[obj] == 2;
seg2DQ[obj_] := MatchQ[obj, {{_?NumericQ, _?NumericQ}, {_?NumericQ, _?NumericQ}}];

point3DQ[obj_] := VectorQ[obj, NumericQ] && Length[obj] == 3;
seg3DQ[obj_] := MatchQ[obj, {{_?NumericQ, _?NumericQ, _?NumericQ}, {_?NumericQ, _?NumericQ, _?NumericQ}}];
eq3DQ[obj_] := Head[obj] === Equal && MemberQ[Variables[List @@ obj], Global`z];

item3DQ[obj_] :=
  point3DQ[obj] ||
  seg3DQ[obj] ||
  eq3DQ[obj] ||
  MatchQ[obj, _InfiniteLine | _Plane | _Point] ||
  (AssociationQ[obj] && KeyExistsQ[obj, "Equation"] && eq3DQ[obj["Equation"]]);

(* \:5185\:90e8\:4ee3\:6570\:4e0e\:5750\:6807\:8f85\:52a9 *)
toConicPoly[expr_ == rhs_, {x_, y_}] := Expand[expr - rhs];
toConicPoly[mat_?MatrixQ /; Dimensions[mat] == {3, 3}, {x_, y_}] :=
  Expand[{x, y, 1} . mat . {x, y, 1}];
toConicPoly[expr_, {x_, y_}] := Expand[expr];

extractCoords[conic_] :=
  Module[{syms = Cases[conic, _Symbol, Infinity], xs, ys},
    xs = Select[syms, StringStartsQ[SymbolName[#], "x"] &];
    ys = Select[syms, StringStartsQ[SymbolName[#], "y"] &];
    {
      If[xs === {}, Global`x, First[xs]],
      If[ys === {}, Global`y, First[ys]]
    }
  ];

canonicalLine[{a_, b_, c_}] :=
  Module[{nrm = Sqrt[a^2 + b^2], sgn},
    If[nrm === 0, $Failed,
      sgn = Which[a =!= 0, Sign[a], b =!= 0, Sign[b], True, 1];
      Simplify[{a, b, c}/(sgn * nrm)]
    ]
  ];

$nonEuclideanBasis = <|"Lengths" -> {1, 1}, "Angle" -> Pi/2, "Gram" -> IdentityMatrix[2]|>;

basisToEuclideanMatrix[] :=
  Module[{lens = $nonEuclideanBasis["Lengths"], ang = $nonEuclideanBasis["Angle"]},
    {
      {lens[[1]], lens[[2]] Cos[ang]},
      {0, lens[[2]] Sin[ang]}
    }
  ];

nonEuclideanTransformExpr2D[expr_, invB_] :=
  Module[{uVec = invB . {Global`x, Global`y}},
    expr /. {Global`x -> uVec[[1]], Global`y -> uVec[[2]]}
  ];

normalizeRange[spec_, fallback_List] :=
  Which[
    MatchQ[spec, {_?NumericQ, _?NumericQ}], spec,
    MatchQ[spec, {{_?NumericQ, _?NumericQ}, __}], First[spec],
    True, fallback
  ];

extractAxisRange[opts_List, axisIdx_Integer, fallback_List] :=
  Module[{pr = FilterRules[opts, PlotRange]},
    If[pr === {},
      fallback,
      With[{val = PlotRange /. First[pr]},
        Which[
          MatchQ[val, {_?NumericQ, _?NumericQ}], val,
          ListQ[val] && Length[val] >= axisIdx && MatchQ[val[[axisIdx]], {_?NumericQ, _?NumericQ}], val[[axisIdx]],
          True, fallback
        ]
      ]
    ]
  ];

extractGraphicsComplexOrCurves2D[g_] :=
  Module[{prims},
    If[Head[g] =!= Graphics,
      Nothing,
      prims = Cases[g[[1]], _GraphicsComplex, {0, Infinity}];
      If[prims =!= {},
        First[prims],
        Cases[g[[1]], _Line | _BSplineCurve, {0, Infinity}]
      ]
    ]
  ];

extractGraphicsComplexOrSurfaces3D[g_] :=
  Module[{prims},
    If[Head[g] =!= Graphics3D,
      Nothing,
      prims = Cases[g[[1]], _GraphicsComplex, {0, Infinity}];
      If[prims =!= {},
        First[prims],
        Cases[g[[1]], _Polygon | _Line | _Tube, {0, Infinity}]
      ]
    ]
  ];

renderSingleGeometry2D[obj_, applyBasis_ : False, range_ : {-10, 10}] :=
  Module[{B = basisToEuclideanMatrix[], invB, rMin = range[[1]], rMax = range[[2]]},
    invB = If[applyBasis && Det[B] =!= 0, Inverse[B], IdentityMatrix[2]];
    Switch[obj,
      _?validLineQ,
        Module[{a, b, c, p1, p2},
          {a, b, c} = obj;
          {p1, p2} = If[
            Abs[b] > $tol,
            {{rMin, -(a rMin + c)/b}, {rMax, -(a rMax + c)/b}},
            {{-c/a, rMin}, {-c/a, rMax}}
          ];
          If[applyBasis, {p1, p2} = (B . #) & /@ {p1, p2}];
          InfiniteLine[{p1, p2}]
        ],
      _Association /; KeyExistsQ[obj, "Equation"] && KeyExistsQ[obj, "Coefficients"],
        renderSingleGeometry2D[obj["Coefficients"], applyBasis, range],
      _Association /; KeyExistsQ[obj, "Equation"] && KeyExistsQ[obj, "Polynomial"],
        renderSingleGeometry2D[obj["Equation"], applyBasis, range],
      _Equal,
        Module[{mapped = If[applyBasis, nonEuclideanTransformExpr2D[obj, invB], obj], g},
          g = ContourPlot[mapped, {Global`x, rMin, rMax}, {Global`y, rMin, rMax}, Evaluated -> True];
          extractGraphicsComplexOrCurves2D[g]
        ],
      _?seg2DQ,
        Module[{pts = If[applyBasis, (B . #) & /@ obj, obj]},
          InfiniteLine[pts]
        ],
      _?point2DQ,
        Point[If[applyBasis, B . obj, obj]],
      _InfiniteLine | _Line | _Point | _Polygon,
        obj,
      _,
        Nothing
    ]
  ];

renderSingleGeometry3D[obj_, range_ : {-6, 6}] :=
  Module[{rMin = range[[1]], rMax = range[[2]], g},
    Switch[obj,
      _?point3DQ,
        Point[obj],
      _?seg3DQ,
        Line[obj],
      _InfiniteLine | _Plane | _Point | _Line | _Polygon,
        obj,
      _Association /; KeyExistsQ[obj, "Equation"],
        renderSingleGeometry3D[obj["Equation"], range],
      _?eq3DQ,
        g = ContourPlot3D[
          obj,
          {Global`x, rMin, rMax},
          {Global`y, rMin, rMax},
          {Global`z, rMin, rMax},
          Mesh -> None,
          ContourStyle -> Directive[Opacity[0.35], RGBColor[0.2, 0.5, 0.85]]
        ];
        extractGraphicsComplexOrSurfaces3D[g],
      _,
        Nothing
    ]
  ];

(* \:76f4\:7ebf\:6784\:9020\:3001\:5206\:70b9\:4e0e 2D \:5173\:7cfb *)
NormalizeLine2D[{a_, b_, c_}] := canonicalLine[{a, b, c}];
LineFromPointSlope2D[{x0_, y0_}, k_] := {k, -1, y0 - k x0};
LineFromSlopeIntercept2D[k_, b_] := {k, -1, b};
LineFromIntercepts2D[aInt_, bInt_] := {1/aInt, 1/bInt, -1};
LineFromTwoPoints2D[{x1_, y1_}, {x2_, y2_}] := {y1 - y2, x2 - x1, x1 y2 - x2 y1};

LineThroughPoints2D[p1_, p2_] /; validPoint2DQ[p1] && validPoint2DQ[p2] :=
  Module[{dx = p2[[1]] - p1[[1]], dy = p2[[2]] - p1[[2]]},
    If[dx^2 + dy^2 <= $tol^2, $Failed, canonicalLine[{-dy, dx, -( -dy p1[[1]] + dx p1[[2]])}]]
  ];

LineIntersection2D[{a1_, b1_, c1_}, {a2_, b2_, c2_}] /;
    validLineQ[{a1, b1, c1}] && validLineQ[{a2, b2, c2}] :=
  Module[{det = a1 b2 - a2 b1},
    If[det == 0, $Failed, {(-c1 b2 + c2 b1)/det, (-a1 c2 + a2 c1)/det}]
  ];

LineAngle2D[{a1_, b1_, c1_}, {a2_, b2_, c2_}] /;
    validLineQ[{a1, b1, c1}] && validLineQ[{a2, b2, c2}] :=
  ArcCos[Clip[Abs[{a1, b1} . {a2, b2}]/(Norm[{a1, b1}] Norm[{a2, b2}]), {0, 1}]];

LineParallelQ2D[l1_, l2_] /; validLineQ[l1] && validLineQ[l2] :=
  Abs[l1[[1]] l2[[2]] - l2[[1]] l1[[2]]] <= $tol;

LinePerpendicularQ2D[l1_, l2_] /; validLineQ[l1] && validLineQ[l2] :=
  Abs[l1[[1]] l2[[1]] + l1[[2]] l2[[2]]] <= $tol;

LineThroughPointAtAngle2D[p_List, {a_, b_, c_}, alpha_] /;
    validPoint2DQ[p] && validLineQ[{a, b, c}] :=
  Module[{nRot = RotationMatrix[alpha] . {a, b}},
    Simplify[{nRot[[1]], nRot[[2]], -(nRot . p)}]
  ];

ParallelLineThroughPoint2D[p_List, line_] :=
  LineThroughPointAtAngle2D[p, line, 0];

PerpendicularLineThroughPoint2D[p_List, line_] :=
  LineThroughPointAtAngle2D[p, line, Pi/2];

PointLineDistance2D[p_List, {a_, b_, c_}] /; validPoint2DQ[p] && validLineQ[{a, b, c}] :=
  Abs[a p[[1]] + b p[[2]] + c]/Sqrt[a^2 + b^2];

SignedPointLineDistance2D[p_List, {a_, b_, c_}] :=
  (a p[[1]] + b p[[2]] + c)/Sqrt[a^2 + b^2];

ParallelLineDistance2D[{a_, b_, c1_}, {a_, b_, c2_}] /;
    validLineQ[{a, b, c1}] && validLineQ[{a, b, c2}] :=
  Abs[SignedPointLineDistance2D[{0, 0}, {a, b, c2}] - SignedPointLineDistance2D[{0, 0}, {a, b, c1}]];
ParallelLineDistance2D[l1_, l2_] /; validLineQ[l1] && validLineQ[l2] := $Failed;

FootOfPerpendicular2D[p_List, {a_, b_, c_}] /; validPoint2DQ[p] && validLineQ[{a, b, c}] :=
  Module[{t = (a p[[1]] + b p[[2]] + c)/(a^2 + b^2)},
    {p[[1]] - a t, p[[2]] - b t}
  ];

ReflectPoint2D[p_List, {a_, b_, c_}] /; validPoint2DQ[p] && validLineQ[{a, b, c}] :=
  2 FootOfPerpendicular2D[p, {a, b, c}] - p;

SectionPoint2D[p1_, p2_, lambda_] :=
  If[lambda === -1, $Failed, Simplify[(p1 + lambda p2)/(1 + lambda)]];

PerpendicularBisector2D[p1_, p2_] :=
  Module[{mid = (p1 + p2)/2, v = p2 - p1},
    If[v === {0, 0}, $Failed, Simplify[{v[[1]], v[[2]], -(v . mid)}]]
  ];

AngleBisectors2D[{a1_, b1_, c1_}, {a2_, b2_, c2_}] :=
  Module[{n1 = Sqrt[a1^2 + b1^2], n2 = Sqrt[a2^2 + b2^2], l1, l2},
    l1 = Simplify[{a1/n1 + a2/n2, b1/n1 + b2/n2, c1/n1 + c2/n2}];
    l2 = Simplify[{a1/n1 - a2/n2, b1/n1 - b2/n2, c1/n1 - c2/n2}];
    {l1, l2}
  ];

SegmentLength2D[p1_, p2_] /; validPoint2DQ[p1] && validPoint2DQ[p2] := Norm[p2 - p1];
SegmentMidpoint2D[p1_, p2_] /; validPoint2DQ[p1] && validPoint2DQ[p2] := (p1 + p2)/2;

PointToSegmentDistance2D[p_, a_, b_] /; validPoint2DQ[p] && validPoint2DQ[a] && validPoint2DQ[b] :=
  Module[{ab = b - a, len2 = (b - a) . (b - a), t},
    If[len2 == 0, Norm[p - a], t = Clip[((p - a) . ab)/len2, {0, 1}]; Norm[p - (a + t ab)]]
  ];

TriangleArea2D[p1_, p2_, p3_] /; validPoint2DQ[p1] && validPoint2DQ[p2] && validPoint2DQ[p3] :=
  ((p2[[1]] - p1[[1]]) (p3[[2]] - p1[[2]]) - (p2[[2]] - p1[[2]]) (p3[[1]] - p1[[1]]))/2;

TriangleCenters2D[a_, b_, c_] :=
  Module[{centroid = (a + b + c)/3, ab = b - a, ac = c - a, d, circum,
          la = Norm[c - b], lb = Norm[c - a], lc = Norm[b - a], incenter, ortho},
    d = 2 (ab[[1]] ac[[2]] - ab[[2]] ac[[1]]);
    circum = If[d === 0, $Failed,
      a + {ac[[2]] (ab . ab) - ab[[2]] (ac . ac), ab[[1]] (ac . ac) - ac[[1]] (ab . ab)}/d
    ];
    incenter = If[la + lb + lc === 0, $Failed, (la a + lb b + lc c)/(la + lb + lc)];
    ortho = If[circum === $Failed, $Failed, 3 centroid - 2 circum];
    <|"Centroid" -> centroid, "Circumcenter" -> circum, "Incenter" -> incenter, "Orthocenter" -> ortho|>
  ];

(* \:5c04\:5f71\:51e0\:4f55\:ff1a\:4ea4\:6bd4\:3001\:8c03\:548c\:5171\:8f6d\:4e0e\:5bf9\:5408 *)
CrossRatio[a_, b_, c_, d_] := Simplify[((c - a)/(c - b))/((d - a)/(d - b))];

HarmonicConjugate[a_, b_, c_] :=
  Module[{d},
    d /. First@Solve[CrossRatio[a, b, c, d] == -1, d]
  ];

InvolutionMatrix[{a_, b_, c_, d_}] :=
  Module[{m1 = {{a + b, -2 a b}, {2, -(a + b)}}, m2},
    m2 = {{c + d, -2 c d}, {2, -(c + d)}};
    Simplify[m1 . m2]
  ];

InvolutionMatrix[p1_, p2_] :=
  Module[{u1 = p1[[1]], v1 = p1[[2]], u2 = p2[[1]], v2 = p2[[2]]},
    Simplify[{{u1 u2 - v1 v2, 2 u1 v1}, {2 u2 v2, -(u1 u2 - v1 v2)}}]
  ];

InvolutionMap[mat_?MatrixQ, {u_, v_}] /; Dimensions[mat] == {2, 2} :=
  Simplify[mat . {u, v}];

InvolutionFixedPoints[mat_?MatrixQ] /; Dimensions[mat] == {2, 2} :=
  Module[{t, eq, sol},
    eq = (mat . {t, 1})[[1]]/(mat . {t, 1})[[2]] == t;
    sol = Solve[eq, t];
    {#, 1} & /@ (t /. sol)
  ];

InvolutionQ[mat_?MatrixQ] /; Dimensions[mat] == {2, 2} :=
  Module[{sq = Simplify[mat . mat]},
    TrueQ@Simplify[sq[[1, 1]] == sq[[2, 2]] && sq[[1, 2]] == 0 && sq[[2, 1]] == 0]
  ];

(* 2D \:5706\:4e0e\:5706\:9525\:66f2\:7ebf *)
CircleLineRelation[c_List, r_?NonNegative, {a_, b_, cLine_}] /;
    validPoint2DQ[c] && validLineQ[{a, b, cLine}] :=
  Module[{d = PointLineDistance2D[c, {a, b, cLine}]},
    Which[Abs[d - r] <= $tol, "Tangent", d > r, "Disjoint", True, "Secant"]
  ];

CircleCircleRelation[c1_, r1_?NonNegative, c2_, r2_?NonNegative] /;
    validPoint2DQ[c1] && validPoint2DQ[c2] :=
  Module[{d = Norm[c2 - c1], sumR = r1 + r2, diffR = Abs[r1 - r2]},
    Which[
      d <= $tol && diffR <= $tol, "Coincident",
      d > sumR + $tol, "DisjointExternal",
      Abs[d - sumR] <= $tol, "TangentExternal",
      d < diffR - $tol, "DisjointInternal",
      Abs[d - diffR] <= $tol, "TangentInternal",
      True, "Intersecting"
    ]
  ];

CircleLineIntersections[c_, r_?NonNegative, {a_, b_, cLine_}] /;
    validPoint2DQ[c] && validLineQ[{a, b, cLine}] :=
  Module[{foot = FootOfPerpendicular2D[c, {a, b, cLine}], d, dir, h},
    d = Norm[foot - c];
    Which[
      d > r + $tol, {},
      Abs[d - r] <= $tol, {foot},
      True,
        dir = {-b, a}/Sqrt[a^2 + b^2];
        h = Sqrt[Max[0, r^2 - d^2]];
        {foot - h dir, foot + h dir}
    ]
  ];

CircleCircleIntersections[c1_, r1_?NonNegative, c2_, r2_?NonNegative] /;
    validPoint2DQ[c1] && validPoint2DQ[c2] :=
  Module[{dVec = c2 - c1, d, a, h, p2, perp},
    d = Norm[dVec];
    Which[
      d <= $tol && Abs[r1 - r2] <= $tol, "Coincident",
      d > r1 + r2 + $tol || d < Abs[r1 - r2] - $tol || d <= $tol, {},
      Abs[d - (r1 + r2)] <= $tol || Abs[d - Abs[r1 - r2]] <= $tol, {c1 + (r1/d) dVec},
      True,
        a = (r1^2 - r2^2 + d^2)/(2 d);
        h = Sqrt[Max[0, r1^2 - a^2]];
        p2 = c1 + (a/d) dVec;
        perp = {-dVec[[2]], dVec[[1]]}/d;
        {p2 + h perp, p2 - h perp}
    ]
  ];

CircleTangentLineAtPoint[c_, r_?NonNegative, p_] /; validPoint2DQ[c] && validPoint2DQ[p] :=
  Module[{v = p - c},
    If[Abs[Norm[v] - r] > 10^-6, $Failed, {v[[1]], v[[2]], -(v . p)}]
  ];

CirclePowerOfPoint[c_, r_?NonNegative, p_] /; validPoint2DQ[c] && validPoint2DQ[p] :=
  (p - c) . (p - c) - r^2;

RadicalAxis[c1_, r1_, c2_, r2_] :=
  Module[{d = 2 (c2 - c1), rhs = (c2 . c2 - r2^2) - (c1 . c1 - r1^2)},
    Simplify[{d[[1]], d[[2]], -rhs}]
  ];

CircleStandardEquation[{cx_, cy_}, r_] := CircleStandardEquation[{cx, cy}, r, {Global`x, Global`y}];
CircleStandardEquation[{cx_, cy_}, r_, {x_, y_}] := (x - cx)^2 + (y - cy)^2 == r^2;

EllipseStandardEquation[{cx_, cy_}, a_, b_] := EllipseStandardEquation[{cx, cy}, a, b, {Global`x, Global`y}];
EllipseStandardEquation[{cx_, cy_}, a_, b_, {x_, y_}] := (x - cx)^2/a^2 + (y - cy)^2/b^2 == 1;

HyperbolaStandardEquation[{cx_, cy_}, a_, b_, axis_ : "X"] :=
  HyperbolaStandardEquation[{cx, cy}, a, b, axis, {Global`x, Global`y}];
HyperbolaStandardEquation[{cx_, cy_}, a_, b_, axis_, {x_, y_}] :=
  Switch[axis,
    "X", (x - cx)^2/a^2 - (y - cy)^2/b^2 == 1,
    "Y", (y - cy)^2/a^2 - (x - cx)^2/b^2 == 1,
    _, $Failed
  ];

ParabolaStandardEquation[{vx_, vy_}, p_, axis_ : "+X"] :=
  ParabolaStandardEquation[{vx, vy}, p, axis, {Global`x, Global`y}];
ParabolaStandardEquation[{vx_, vy_}, p_, axis_, {x_, y_}] :=
  Switch[axis,
    "+X", (y - vy)^2 == 2 p (x - vx),
    "-X", (y - vy)^2 == -2 p (x - vx),
    "+Y", (x - vx)^2 == 2 p (y - vy),
    "-Y", (x - vx)^2 == -2 p (y - vy),
    _, $Failed
  ];

ConicFocusDirectrixDefinition[focus_, line_, e_] :=
  ConicFocusDirectrixDefinition[focus, line, e, {Global`x, Global`y}];
ConicFocusDirectrixDefinition[focus_, {a_, b_, c_}, e_, {x_, y_}] :=
  Simplify[Sqrt[(x - focus[[1]])^2 + (y - focus[[2]])^2] == e * Abs[a x + b y + c]/Sqrt[a^2 + b^2]];

ConicFocalDistanceDefinition[f1_, f2_, k_, kind_ : "Ellipse"] :=
  ConicFocalDistanceDefinition[f1, f2, k, kind, {Global`x, Global`y}];
ConicFocalDistanceDefinition[f1_, f2_, k_, kind_, {x_, y_}] :=
  Module[{d1, d2},
    d1 = Sqrt[(x - f1[[1]])^2 + (y - f1[[2]])^2];
    d2 = Sqrt[(x - f2[[1]])^2 + (y - f2[[2]])^2];
    Switch[kind,
      "Ellipse", d1 + d2 == k,
      "Hyperbola", Abs[d1 - d2] == k,
      _, $Failed
    ]
  ];

ConicBifocalDefinition[f1_, f2_, k_] :=
  ConicBifocalDefinition[f1, f2, k, {Global`x, Global`y}];
ConicBifocalDefinition[f1_, f2_, k_, {x_, y_}] :=
  Sqrt[(x - f1[[1]])^2 + (y - f1[[2]])^2] * Sqrt[(x - f2[[1]])^2 + (y - f2[[2]])^2] == k;

ConicDirectrix["Ellipse", {{cx_, cy_}, a_, b_, axis_ : "X"}, side_ : 1] :=
  Module[{c = Sqrt[Abs[a^2 - b^2]], e},
    If[c === 0, $Failed,
      e = c/Max[a, b];
      Switch[axis,
        "X", {1, 0, -(cx + side * a/e)},
        "Y", {0, 1, -(cy + side * a/e)},
        _, $Failed
      ]
    ]
  ];
ConicDirectrix["Hyperbola", {{cx_, cy_}, a_, b_, axis_ : "X"}, side_ : 1] :=
  Module[{c = Sqrt[a^2 + b^2], e = Sqrt[a^2 + b^2]/a},
    Switch[axis,
      "X", {1, 0, -(cx + side * a/e)},
      "Y", {0, 1, -(cy + side * a/e)},
      _, $Failed
    ]
  ];
ConicDirectrix["Parabola", {{vx_, vy_}, p_, axis_ : "+X"}, _ : 1] :=
  Switch[axis,
    "+X", {1, 0, -(vx - p)},
    "-X", {1, 0, -(vx + p)},
    "+Y", {0, 1, -(vy - p)},
    "-Y", {0, 1, -(vy + p)},
    _, $Failed
  ];

ConicFocalParameter["Parabola", {_, p_, ___}] := p;
ConicFocalParameter["Ellipse", {_, a_, b_, ___}] := If[a >= b, b^2/a, a^2/b];
ConicFocalParameter["Hyperbola", {_, a_, b_, ___}] := b^2/a;
ConicFocalParameter["Circle", {_, r_}] := r;

ConicLatusRectum[kind_, params_] := 2 ConicFocalParameter[kind, params];

ConicTangentAtPoint[conic_, {x0_, y0_}] :=
  Module[{coords = extractCoords[conic], x, y, poly, grad},
    {x, y} = coords;
    poly = toConicPoly[conic, {x, y}];
    grad = D[poly, {{x, y}}] /. {x -> x0, y -> y0};
    Simplify[{grad[[1]], grad[[2]], -(grad . {x0, y0})}]
  ];

ConicParametric["Circle", {{cx_, cy_}, r_}, t_] := {cx + r Cos[t], cy + r Sin[t]};
ConicParametric["Ellipse", {{cx_, cy_}, a_, b_}, t_] := {cx + a Cos[t], cy + b Sin[t]};
ConicParametric["Hyperbola", {{cx_, cy_}, a_, b_, axis_ : "X"}, t_] :=
  Switch[axis,
    "X", {cx + a Sec[t], cy + b Tan[t]},
    "Y", {cx + b Tan[t], cy + a Sec[t]},
    _, $Failed
  ];
ConicParametric["Parabola", {{vx_, vy_}, p_, axis_ : "+X"}, t_] :=
  Switch[axis,
    "+X", {vx + 2 p t^2, vy + 2 p t},
    "-X", {vx - 2 p t^2, vy + 2 p t},
    "+Y", {vx + 2 p t, vy + 2 p t^2},
    "-Y", {vx + 2 p t, vy - 2 p t^2},
    _, $Failed
  ];

ConicFocalRadius[p_, e_, theta_] := p/(1 - e Cos[theta]);

ConicMatrix[{A_, B_, C_, D_, E_, F_}] := {
  {A, B/2, D/2},
  {B/2, C, E/2},
  {D/2, E/2, F}
};

ConicPolarLine[mat_?MatrixQ, {x0_, y0_}] /; Dimensions[mat] == {3, 3} :=
  Simplify[{x0, y0, 1} . mat];

ConicPolarPoint[mat_?MatrixQ, {a_, b_, c_}] /; Dimensions[mat] == {3, 3} :=
  Module[{pt = LinearSolve[mat, {a, b, c}]},
    If[pt[[3]] === 0, pt, Simplify[pt[[1 ;; 2]]/pt[[3]]]]
  ];

ConicDualEquation[mat_?MatrixQ, {u_, v_, w_}] /; Dimensions[mat] == {3, 3} :=
  Simplify[{u, v, w} . Inverse[mat] . {u, v, w}] == 0;

LinePencil[{a1_, b1_, c1_}, {a2_, b2_, c2_}, param_ : Global`t] :=
  Module[{coeffs = Simplify[{a1, b1, c1} + param {a2, b2, c2}], x = Global`x, y = Global`y},
    <|
      "Parameter" -> param,
      "Coefficients" -> coeffs,
      "Equation" -> (coeffs[[1]] x + coeffs[[2]] y + coeffs[[3]] == 0)
    |>
  ];

ConicPencil[conic1_, conic2_, param_ : Global`k] :=
  Module[{coords = extractCoords[{conic1, conic2}], poly1, poly2, poly},
    poly1 = toConicPoly[conic1, coords];
    poly2 = toConicPoly[conic2, coords];
    poly = Expand[poly1 + param poly2];
    <|
      "Parameter" -> param,
      "Polynomial" -> poly,
      "Equation" -> (poly == 0)
    |>
  ];

(* \:8054\:7acb\:6d88\:5143\:3001\:97e6\:8fbe\:5b9a\:7406\:4e0e\:5f26\:957f *)
LineConicEliminate[{a_, b_, c_}, conic_, var_] :=
  Module[{coords = extractCoords[conic], x, y, poly, sub},
    {x, y} = coords;
    poly = toConicPoly[conic, {x, y}];
    Which[
      var === x && b =!= 0,
        sub = y -> -(a x + c)/b;
        Expand[Numerator@Together[poly /. sub]],
      var === y && a =!= 0,
        sub = x -> -(b y + c)/a;
        Expand[Numerator@Together[poly /. sub]],
      True,
        First@GroebnerBasis[{a x + b y + c, poly}, {var}, {x, y}]
    ]
  ];

LineConicVieta[{a_, b_, c_}, conic_, var_] :=
  Module[{quad = LineConicEliminate[{a, b, c}, conic, var], coefA, coefB, coefC},
    If[Exponent[quad, var] =!= 2,
      <|"Equation" -> quad, "Error" -> "NotQuadratic"|>,
      coefA = Coefficient[quad, var, 2];
      coefB = Coefficient[quad, var, 1];
      coefC = Coefficient[quad, var, 0];
      <|
        "Equation" -> quad,
        "Discriminant" -> Simplify[coefB^2 - 4 coefA coefC],
        "Sum" -> Simplify[-coefB/coefA],
        "Product" -> Simplify[coefC/coefA]
      |>
    ]
  ];

SymmetricToVieta[expr_, {x1_, x2_}, {sVar_, pVar_}] :=
  Module[{num = Numerator@Together[expr], den = Denominator@Together[expr], redNum, redDen},
    redNum = First@SymmetricReduction[num, {x1, x2}, {sVar, pVar}];
    If[den === 1,
      Simplify[redNum],
      redDen = First@SymmetricReduction[den, {x1, x2}, {sVar, pVar}];
      Simplify[redNum/redDen]
    ]
  ];

ChordLengthLineConic[{a_, b_, c_}, conic_] :=
  Module[{coords = extractCoords[conic], x, y, quad, coefA, coefB, coefC, delta, k},
    {x, y} = coords;
    Which[
      b =!= 0,
        quad = LineConicEliminate[{a, b, c}, conic, x];
        coefA = Coefficient[quad, x, 2];
        If[coefA === 0, $Failed,
          coefB = Coefficient[quad, x, 1];
          coefC = Coefficient[quad, x, 0];
          delta = coefB^2 - 4 coefA coefC;
          k = -a/b;
          Simplify[Sqrt[1 + k^2] * Sqrt[delta]/Abs[coefA]]
        ],
      a =!= 0,
        quad = LineConicEliminate[{a, b, c}, conic, y];
        coefA = Coefficient[quad, y, 2];
        If[coefA === 0, $Failed,
          coefB = Coefficient[quad, y, 1];
          coefC = Coefficient[quad, y, 0];
          delta = coefB^2 - 4 coefA coefC;
          Simplify[Sqrt[delta]/Abs[coefA]]
        ],
      True,
        $Failed
    ]
  ];

(* \:975e\:6b27\:6c0f\:5750\:6807\:7cfb *)
SetNonEuclideanBasis[len1_, len2_, angle_] :=
  Module[{g12 = len1 len2 Cos[angle], gram},
    gram = Simplify[{{len1^2, g12}, {g12, len2^2}}];
    $nonEuclideanBasis = <|"Lengths" -> {len1, len2}, "Angle" -> angle, "Gram" -> gram|>;
    gram
  ];

NonEuclideanGramMatrix[] := $nonEuclideanBasis["Gram"];

NonEuclideanLineParam[pA_List, pB_List, lambda_ : Global`\[Lambda]] :=
  Simplify[lambda pA + (1 - lambda) pB];

NonEuclideanLineIntersection[{pA1_List, pB1_List}, {pA2_List, pB2_List}] :=
  Module[{lam = Unique["lam"], mu = Unique["mu"], eqs, sol, pt},
    eqs = Thread[NonEuclideanLineParam[pA1, pB1, lam] == NonEuclideanLineParam[pA2, pB2, mu]];
    sol = Solve[eqs, {lam, mu}];
    If[sol === {} || Head[sol] === Solve,
      $Failed,
      pt = Simplify[NonEuclideanLineParam[pA1, pB1, lam] /. First[sol]];
      <|"Point" -> pt, "Parameters" -> First[sol]|>
    ]
  ];

NonEuclideanDot[u_List, v_List] := Simplify[u . NonEuclideanGramMatrix[] . v];

NonEuclideanNorm[v_List] := Simplify[Sqrt[NonEuclideanDot[v, v]]];

NonEuclideanAngle[u_List, v_List] :=
  Module[{nu = NonEuclideanNorm[u], nv = NonEuclideanNorm[v]},
    If[nu === 0 || nv === 0, $Failed, Simplify[ArcCos[NonEuclideanDot[u, v]/(nu nv)]]]
  ];

NonEuclideanPolarizationIdentity[u_List, v_List] :=
  Module[{dotUV = NonEuclideanDot[u, v], nPlus = NonEuclideanNorm[u + v], nMinus = NonEuclideanNorm[u - v]},
    <|
      "Dot" -> dotUV,
      "Identity" -> Simplify[dotUV == (nPlus^2 - nMinus^2)/4]
    |>
  ];

NonEuclideanPointLineDistance[p_List, {pA_List, pB_List}] :=
  Module[{d = pB - pA, w = p - pA, g = NonEuclideanGramMatrix[], denom, t, foot},
    denom = d . g . d;
    If[denom === 0,
      NonEuclideanNorm[w],
      t = Simplify[(w . g . d)/denom];
      foot = pA + t d;
      NonEuclideanNorm[p - foot]
    ]
  ];

NonEuclideanParallelLineDistance[{pA1_List, pB1_List}, {pA2_List, pB2_List}] :=
  Module[{d1 = pB1 - pA1, d2 = pB2 - pA2, g = NonEuclideanGramMatrix[], crossCheck},
    crossCheck = Simplify[Det[{d1, d2}]];
    If[crossCheck =!= 0, $Failed, NonEuclideanPointLineDistance[pA1, {pA2, pB2}]]
  ];

(* 3D \:51e0\:4f55 *)
PointPlaneDistance3D[p_, {a_, b_, c_, d_}] /; validPoint3DQ[p] && validPlane3DQ[{a, b, c, d}] :=
  Abs[{a, b, c} . p + d]/Norm[{a, b, c}];

PointLineDistance3D[p_, {p0_, v_}] /; validPoint3DQ[p] && validPoint3DQ[p0] && validVec3DQ[v] :=
  Norm[Cross[p - p0, v]]/Norm[v];

LineIntersection3D[{p1_, v1_}, {p2_, v2_}] /;
    validPoint3DQ[p1] && validVec3DQ[v1] && validPoint3DQ[p2] && validVec3DQ[v2] :=
  Module[{dp = p2 - p1, crossV = Cross[v1, v2], sol, s, t},
    If[Norm[crossV] <= $tol,
      If[Norm[Cross[dp, v1]] <= $tol, {"Coincident", p1}, $Failed],
      If[Abs[dp . crossV] > $tol,
        $Failed,
        sol = Solve[p1 + s v1 == p2 + t v2, {s, t}];
        If[sol === {} || Head[sol] === Solve, $Failed, p1 + (s /. First[sol]) v1]
      ]
    ]
  ];

LineLineDistance3D[{p1_, v1_}, {p2_, v2_}] /;
    validPoint3DQ[p1] && validVec3DQ[v1] && validPoint3DQ[p2] && validVec3DQ[v2] :=
  Module[{crossV = Cross[v1, v2]},
    If[Norm[crossV] <= $tol,
      PointLineDistance3D[p1, {p2, v2}],
      Abs[(p2 - p1) . crossV]/Norm[crossV]
    ]
  ];

FootOfPerpendicularLine3D[p_, {p0_, v_}] /; validPoint3DQ[p] && validPoint3DQ[p0] && validVec3DQ[v] :=
  p0 + (((p - p0) . v)/(v . v)) v;

ReflectPointLine3D[p_, line_] /; validPoint3DQ[p] :=
  2 FootOfPerpendicularLine3D[p, line] - p;

FootOfPerpendicularPlane3D[p_, {a_, b_, c_, d_}] /; validPoint3DQ[p] && validPlane3DQ[{a, b, c, d}] :=
  Module[{n = {a, b, c}}, p - ((n . p + d)/(n . n)) n];

ReflectPointPlane3D[p_, pl_] /; validPoint3DQ[p] && validPlane3DQ[pl] :=
  2 FootOfPerpendicularPlane3D[p, pl] - p;

LinePlaneIntersection3D[{p0_, v_}, {a_, b_, c_, d_}] /;
    validPoint3DQ[p0] && validVec3DQ[v] && validPlane3DQ[{a, b, c, d}] :=
  Module[{n = {a, b, c}, denom = n . v, num = -(n . p0 + d)},
    Which[
      Abs[denom] <= $tol && Abs[num] <= $tol, "Contained",
      Abs[denom] <= $tol, $Failed,
      True, p0 + (num/denom) v
    ]
  ];

PlanePlaneIntersectionLine3D[{a1_, b1_, c1_, d1_}, {a2_, b2_, c2_, d2_}] /;
    validPlane3DQ[{a1, b1, c1, d1}] && validPlane3DQ[{a2, b2, c2, d2}] :=
  Module[{n1 = {a1, b1, c1}, n2 = {a2, b2, c2}, dir, sol, x, y, z},
    dir = Cross[n1, n2];
    If[Norm[dir] <= $tol,
      If[Abs[d1/Norm[n1] - Sign[n1 . n2] d2/Norm[n2]] <= $tol, "Coincident", $Failed],
      sol = Quiet@LinearSolve[{n1, n2}, {-d1, -d2}];
      If[!VectorQ[sol],
        sol = {x, y, z} /. First@Solve[{n1 . {x, y, z} == -d1, n2 . {x, y, z} == -d2, z == 0}, {x, y, z}]
      ];
      {sol, dir}
    ]
  ];

PlaneThroughPoints3D[p1_, p2_, p3_] /; validPoint3DQ[p1] && validPoint3DQ[p2] && validPoint3DQ[p3] :=
  Module[{n = Cross[p2 - p1, p3 - p1]},
    If[Norm[n] <= $tol, $Failed, Append[n, -(n . p1)]]
  ];

AngleBetweenLines3D[v1_, v2_] /; validVec3DQ[v1] && validVec3DQ[v2] :=
  ArcCos[Clip[Abs[v1 . v2]/(Norm[v1] Norm[v2]), {0, 1}]];

AngleBetweenPlanes3D[pl1_, pl2_] /; validPlane3DQ[pl1] && validPlane3DQ[pl2] :=
  AngleBetweenLines3D[pl1[[1 ;; 3]], pl2[[1 ;; 3]]];

AngleLinePlane3D[v_, pl_] /; validVec3DQ[v] && validPlane3DQ[pl] :=
  Module[{n = pl[[1 ;; 3]]}, ArcSin[Clip[Abs[v . n]/(Norm[v] Norm[n]), {0, 1}]]];

SphereLineRelation3D[c_, r_?NonNegative, {p0_, v_}] /;
    validPoint3DQ[c] && validPoint3DQ[p0] && validVec3DQ[v] :=
  Module[{d = PointLineDistance3D[c, {p0, v}]},
    Which[Abs[d - r] <= $tol, "Tangent", d > r, "Disjoint", True, "Secant"]
  ];

SphereSphereRelation3D[c1_, r1_?NonNegative, c2_, r2_?NonNegative] /;
    validPoint3DQ[c1] && validPoint3DQ[c2] :=
  Module[{d = Norm[c2 - c1], sumR = r1 + r2, diffR = Abs[r1 - r2]},
    Which[
      d <= $tol && diffR <= $tol, "Coincident",
      d > sumR + $tol, "DisjointExternal",
      Abs[d - sumR] <= $tol, "TangentExternal",
      d < diffR - $tol, "DisjointInternal",
      Abs[d - diffR] <= $tol, "TangentInternal",
      True, "Intersecting"
    ]
  ];

SpherePlaneRelation3D[c_, r_?NonNegative, pl_] /; validPoint3DQ[c] && validPlane3DQ[pl] :=
  Module[{d = PointPlaneDistance3D[c, pl]},
    Which[Abs[d - r] <= $tol, "Tangent", d > r, "Disjoint", True, "Secant"]
  ];

SphereTangentPlaneAtPoint3D[c_, r_?NonNegative, p_] /; validPoint3DQ[c] && validPoint3DQ[p] :=
  Module[{n = p - c},
    If[Abs[Norm[n] - r] > 10^-6, $Failed, Append[n, -(n . p)]]
  ];

TetrahedronVolume3D[a_, b_, c_, d_] /;
    validPoint3DQ[a] && validPoint3DQ[b] && validPoint3DQ[c] && validPoint3DQ[d] :=
  Abs[Det[{b - a, c - a, d - a}]]/6;

(* \:7edf\:4e00\:7ed8\:56fe\:9002\:914d *)
Options[GeometryGraphics2D] = Join[
  FilterRules[Options[Graphics], Except[Options[GeometryGraphics2D]]],
  {
    PlotRange -> Automatic,
    BasisTransform -> False,
    PlotRange2D -> Automatic,
  }
];

Options[GeometryGraphics3D] = Join[
  FilterRules[Options[Graphics], Except[Options[GeometryGraphics3D]]],
  {
    PlotRange -> Automatic,
    PlotRange3D -> Automatic
  }
];

GeometryGraphics2D[items_List, opts : OptionsPattern[]] :=
  Module[{
    applyBasis = TrueQ[OptionValue[BasisTransform]],
    optList = {opts},
    raw2D = OptionValue[PlotRange2D],
    r2D, graphicsOpts
  },
    r2D = If[raw2D === Automatic, extractAxisRange[optList, 1, {-10, 10}], normalizeRange[raw2D, {-10, 10}]];
    graphicsOpts = FilterRules[optList, Except[BasisTransform | PlotRange2D | PlotRange3D]];
    Graphics[
      renderSingleGeometry2D[#, applyBasis, r2D] & /@ items,
      Axes -> True,
      graphicsOpts
    ]
  ];

GeometryGraphics3D[items_List, opts : OptionsPattern[]] :=
  Module[{
    optList = {opts},
    raw3D = OptionValue[PlotRange3D],
    r3D, graphicsOpts
  },
    r3D = If[raw3D === Automatic, extractAxisRange[optList, 3, {-6, 6}], normalizeRange[raw3D, {-6, 6}]];
    graphicsOpts = FilterRules[optList, Except[BasisTransform | PlotRange2D | PlotRange3D]];
    Graphics3D[
      renderSingleGeometry3D[#, r3D] & /@ Select[items, item3DQ],
      Axes -> True,
      BoxRatios -> Automatic,
      graphicsOpts
    ]
  ];

End[];

SetAttributes[
  {
    NormalizeLine2D, LineFromPointSlope2D, LineFromSlopeIntercept2D, LineFromIntercepts2D, LineFromTwoPoints2D,
    LineThroughPoints2D, LineIntersection2D, LineAngle2D, LineParallelQ2D, LinePerpendicularQ2D,
    LineThroughPointAtAngle2D, ParallelLineThroughPoint2D, PerpendicularLineThroughPoint2D,
    PointLineDistance2D, SignedPointLineDistance2D, ParallelLineDistance2D, FootOfPerpendicular2D, ReflectPoint2D,
    SectionPoint2D, PerpendicularBisector2D, AngleBisectors2D,
    SegmentLength2D, SegmentMidpoint2D, PointToSegmentDistance2D, TriangleArea2D, TriangleCenters2D,
    CrossRatio, HarmonicConjugate, InvolutionMatrix, InvolutionMap, InvolutionFixedPoints, InvolutionQ,
    CircleLineRelation, CircleCircleRelation, CircleLineIntersections, CircleCircleIntersections,
    CircleTangentLineAtPoint, CirclePowerOfPoint, RadicalAxis,
    CircleStandardEquation, EllipseStandardEquation, HyperbolaStandardEquation, ParabolaStandardEquation,
    ConicFocusDirectrixDefinition, ConicFocalDistanceDefinition, ConicBifocalDefinition,
    ConicDirectrix, ConicFocalParameter, ConicLatusRectum, ConicTangentAtPoint,
    ConicParametric, ConicFocalRadius, ConicMatrix, ConicPolarLine, ConicPolarPoint, ConicDualEquation,
    LinePencil, ConicPencil,
    LineConicEliminate, LineConicVieta, SymmetricToVieta, ChordLengthLineConic,
    SetNonEuclideanBasis, NonEuclideanGramMatrix, NonEuclideanLineParam,
    NonEuclideanLineIntersection, NonEuclideanDot, NonEuclideanNorm, NonEuclideanAngle,
    NonEuclideanPolarizationIdentity, NonEuclideanPointLineDistance, NonEuclideanParallelLineDistance,
    PointPlaneDistance3D, PointLineDistance3D, LineIntersection3D, LineLineDistance3D,
    FootOfPerpendicularLine3D, ReflectPointLine3D, FootOfPerpendicularPlane3D, ReflectPointPlane3D,
    LinePlaneIntersection3D, PlanePlaneIntersectionLine3D, PlaneThroughPoints3D,
    AngleBetweenLines3D, AngleBetweenPlanes3D, AngleLinePlane3D,
    SphereLineRelation3D, SphereSphereRelation3D, SpherePlaneRelation3D, SphereTangentPlaneAtPoint3D,
    TetrahedronVolume3D,
    BasisTransform, PlotRange2D, PlotRange3D,
    GeometryGraphics2D, GeometryGraphics3D
  },
  {Protected, ReadProtected}
];

EndPackage[];
