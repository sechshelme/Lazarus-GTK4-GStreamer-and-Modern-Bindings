unit five_Mesh;

interface

uses
  fp_glib2, fp_cglm,
  fp_five_obj, fp_libfive, fp_libfive_stdlib;

type
  TDrawFunc = function: TFiveClass;

  TManifold_Mesh = class(TObject)
  protected
    mesh: Plibfive_mesh;
  public
    constructor Create(drawfunc: TDrawFunc);
    destructor Destroy; override;
    function get_verts_cnt: SizeUInt;
    function get_verts_data: Psingle;
    function get_tris_cnt: SizeUInt;
    function get_tris_data: PUInt32;
  end;

implementation

constructor TManifold_Mesh.Create(drawfunc: TDrawFunc);
const
  scale = 0.3;
var
  fitting: TFiveClass;

  function GetBound(bnd: single): Tlibfive_region3;
  begin
    Result.items2d := [[-bnd, bnd], [-bnd, bnd], [-bnd, bnd]];
  end;

begin
  inherited Create;
  mesh := nil;

  if drawfunc <> nil then begin
    fitting := drawfunc();
    fitting := TFiveClass.five_scale_xyz(fitting, [scale, scale, scale], [0.0, 0.0, 0.0], True);
    mesh := libfive_tree_render_mesh(fitting.obj, GetBound(48.0), 10.0);
    fitting.Free;
  end;
end;

destructor TManifold_Mesh.Destroy;
begin
  if mesh <> nil then begin
    libfive_mesh_delete(mesh);
  end;
  inherited Destroy;
end;

function TManifold_Mesh.get_verts_cnt: SizeUInt;
begin
  if mesh = nil then begin
    Result := 0;
  end else begin
    Result := mesh^.vert_count;
  end;
end;

function TManifold_Mesh.get_verts_data: Psingle;
begin
  if (mesh = nil) or (mesh^.vert_count = 0) then begin
    Result := nil;
  end else begin
    Result := PSingle(mesh^.verts);
  end;
end;

function TManifold_Mesh.get_tris_cnt: SizeUInt;
begin
  if mesh = nil then begin
    Result := 0;
  end else begin
    Result := mesh^.tri_count * 3;
  end;
end;

function TManifold_Mesh.get_tris_data: PUInt32;
begin
  if (mesh = nil) or (mesh^.tri_count = 0) then begin
    Result := nil;
  end else begin
    Result := PUInt32(mesh^.tris);
  end;
end;

end.
