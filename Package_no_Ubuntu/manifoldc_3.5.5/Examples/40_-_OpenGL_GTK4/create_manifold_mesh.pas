unit Create_Manifold_Mesh;

interface

uses
  fp_glib2,
  fp_manifold_obj;

function CreateCubeMash: TManifoldClass;
function CreateHoleCubeMesh: TManifoldClass;
function CreateDonutMesh: TManifoldClass;

implementation

function CreateCubeMash: TManifoldClass;
begin
  Result := TManifoldClass.cube(10.0, 10.0, 10.0, 15);
end;

function CreateHoleCubeMesh: TManifoldClass;
const
  Sektor = 32;
var
  i: integer;
  hole, hole2: TManifoldClass;
  HoleCount: integer;
begin
  HoleCount := g_random_int_range(4, 16);

  Result := TManifoldClass.cube(10.0, 10.0, 10.0, 15);

  hole := TManifoldClass.cube(20.0, 6.0, 6.0, 1);
  hole := TManifoldClass.rotate(hole, 20.0, 0.0, 0.0, True);
  Result := TManifoldClass.difference(Result, hole, True, True);

  hole := TManifoldClass.cylinder(20.0, 3.5, 3.5, Sektor, 1);
  hole := TManifoldClass.rotate(hole, 90.0, 0.0, 0.0, True);
  Result := TManifoldClass.difference(Result, hole, True, True);

  hole := TManifoldClass.cylinder(20.0, 3.5, 3.5, Sektor + 5, 1);
  Result := TManifoldClass.difference(Result, hole, True, True);

  hole := TManifoldClass.cylinder(20.0, 0.5, 0.5, Sektor + 5, 1);
  hole := TManifoldClass.translate(hole, 4.25, 0.0, 0.0, True);
  for i := 0 to HoleCount - 1 do begin
    hole2 := TManifoldClass.rotate(hole, 0.0, 0.0, 360 / HoleCount * i, False);
    Result := TManifoldClass.difference(Result, hole2, True, True);
  end;
  hole.Free;
end;

function CreateDonutMesh: TManifoldClass;
const
  Sektor = 64;
  RingRadius = 7.5;
  RohrRadius = 2.5;
  BolzenRadius = 1.2;
var
  HoleCount: integer;
var
  i: integer;
  profilCS: TCrossSectionClass;
  profilPolys: TPolygonsClass;
  hole, hole2: TManifoldClass;
begin
  HoleCount := g_random_int_range(4, 16);

  profilCS := TCrossSectionClass.cross_section_circle(RohrRadius, Sektor);
  profilCS := TCrossSectionClass.cross_section_translate(profilCS, RingRadius, 0.0, True);
  profilPolys := TPolygonsClass.cross_section_to_polygons(profilCS, True);

  Result := TManifoldClass.revolve(profilPolys, Sektor, 360.0, True);

  hole := TManifoldClass.cylinder(RingRadius + RohrRadius * 2.0, BolzenRadius, BolzenRadius, 24, 0);
  hole := TManifoldClass.rotate(hole, 0.0, 90.0, 0.0, True);

  for i := 0 to HoleCount - 1 do begin
    hole2 := TManifoldClass.rotate(hole, 0.0, 0.0, 360.0 / HoleCount * i, False);
    Result := TManifoldClass.difference(Result, hole2, True, True);
  end;

  hole.Free;
end;

end.
