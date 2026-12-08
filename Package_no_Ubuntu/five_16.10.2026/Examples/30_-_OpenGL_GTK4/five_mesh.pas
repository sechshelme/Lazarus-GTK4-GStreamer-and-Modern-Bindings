unit five_Mesh;

interface

uses
  fp_glib2, fp_cglm,
  fp_five_obj, fp_libfive, fp_libfive_stdlib;

type
  TDrawFunc = function: TFiveClass;

  { TManifold_Mesh }

  TManifold_Mesh = class(TObject)
  protected
    mesh: Plibfive_mesh;
    interleaved_data: array of single;
    split_indices: array of uint32;
    split_vert_cnt: SizeUInt;
    procedure BuildInterleavedBuffer;
  public
    constructor Create(drawfunc: TDrawFunc);
    destructor Destroy; override;
    function get_verts_cnt: SizeUInt;
    function get_verts_data: Psingle;
    function get_tris_cnt: SizeUInt;
    function get_tris_data: PUInt32;
  end;

implementation

procedure TManifold_Mesh.BuildInterleavedBuffer;
var
  i, j, k: uint32;
  v: array[0..2] of Tvec3;
  u, w, n: Tvec3;
begin
  if mesh <> nil then begin

    split_vert_cnt := mesh^.tri_count * 3;
    SetLength(interleaved_data, split_vert_cnt * 6);

    for i := 0 to mesh^.tri_count - 1 do begin
      for j := 0 to 2 do begin
        v[j] := Tvec3(mesh^.verts[mesh^.tris[i].items[j]]);
      end;

      glmc_vec3_sub(v[1], v[0], u);
      glmc_vec3_sub(v[2], v[0], w);
      glmc_vec3_crossn(u, w, n);

      for j := 0 to 2 do begin
        for k := 0 to 2 do begin
          interleaved_data[(i * 3 + j) * 6 + k] := v[j][k];
          interleaved_data[(i * 3 + j) * 6 + k + 3] := n[k];
        end;
      end;
    end;
  end;
end;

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
    fitting:= TFiveClass.five_scale_xyz(fitting, [scale,scale,scale],[0.0,0.0,0.0], True);
  end else begin
    fitting := nil;
  end;

  mesh := libfive_tree_render_mesh(fitting.obj, GetBound(48.0), 10.0);
  fitting.Free;

  BuildInterleavedBuffer;
end;

destructor TManifold_Mesh.Destroy;
begin
  if mesh <> nil then begin
    libfive_mesh_delete(mesh);
  end;
  SetLength(interleaved_data, 0);
  SetLength(split_indices, 0);
  inherited Destroy;
end;

function TManifold_Mesh.get_verts_cnt: SizeUInt;
begin
  Result := split_vert_cnt;
  WriteLn(Result);
end;

function TManifold_Mesh.get_verts_data: Psingle;
begin
  if split_vert_cnt = 0 then begin
    Result := nil;
  end else begin
    Result := @interleaved_data[0];
  end;
end;

function TManifold_Mesh.get_tris_cnt: SizeUInt;
begin
  if mesh = nil then begin
    Result := 0;
  end else begin
    Result := mesh^.tri_count;
  end;
end;

function TManifold_Mesh.get_tris_data: PUInt32;
begin
  if Length(split_indices) = 0 then begin
    Result := nil;
  end else begin
    Result := @split_indices[0];
  end;
end;

end.
