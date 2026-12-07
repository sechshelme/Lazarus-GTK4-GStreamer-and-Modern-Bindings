unit five_Mesh;

interface

uses
  fp_glib2,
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
    procedure BuildInterleavedBuffer(scale: single);
  public
    constructor Create(drawfunc: TDrawFunc = nil);
    destructor Destroy; override;
    function get_verts_cnt: SizeUInt;
    function get_verts_data: Psingle;
    function get_tris_cnt: SizeUInt;
    function get_tris_data: PUInt32;
  end;

implementation

uses
  Math;

type
  TPipeValue = record
    o, i, l: single;
  end;

  TPipe = record
    inner, outer: TFiveClass;
  end;

function GetBound(bnd: single): Tlibfive_region3;
begin
  Result.items2d := [[-bnd, bnd], [-bnd, bnd], [-bnd, bnd]];
end;

function GetPipe(val: TPipeValue; angle, z_offset_o, z_offset_i, len_add_o, overhang: single; center_z: boolean): TPipe;
var
  len_o, len_i, pos_o, pos_i: single;
begin
  len_o := val.l + len_add_o;
  len_i := val.l + overhang;

  if center_z then begin
    pos_o := -len_o / 2.0;
    pos_i := -len_i / 2.0;
  end else begin
    pos_o := z_offset_o;
    pos_i := z_offset_i;
  end;

  Result.outer := TFiveClass.five_cylinder_z(val.o, len_o, [0.0, 0.0, pos_o]);
  Result.outer := TFiveClass.five_rotate_y(Result.outer, angle, [0.0, 0.0, 0.0], True);

  Result.inner := TFiveClass.five_cylinder_z(val.i, len_i, [0.0, 0.0, pos_i]);
  Result.inner := TFiveClass.five_rotate_y(Result.inner, angle, [0.0, 0.0, 0.0], True);
end;

function AddPort(base, port: TPipe; radius: single): TPipe;
begin
  Result.outer := TFiveClass.five_blend_expt_unit(base.outer, port.outer, radius, True, True);
  Result.inner := TFiveClass.five_blend_expt_unit(base.inner, port.inner, radius, True, True);
end;

procedure TManifold_Mesh.BuildInterleavedBuffer(scale: single);
const
  COS_THRESHOLD = 0.819;
var
  i, j, k, triCnt, vertCnt, vIdx, otherTri: uint32;
  idx: array[0..2] of uint32;
  pVerts: Plibfive_vec3;
  pTris: Plibfive_tri;
  v0, v1, v2: Tlibfive_vec3;
  ux, uy, uz, vx, vy, vz, len, dot: single;
  faceNormals: array of Tlibfive_vec3;
  vertTriHead: array of int32;
  triNext: array of int32;
  curNode: int32;
  fn, sumN: Tlibfive_vec3;
begin
  split_vert_cnt := 0;
  if (mesh = nil) or (mesh^.vert_count = 0) or (mesh^.tri_count = 0) then begin
    Exit;
  end;

  pVerts := mesh^.verts;
  pTris := mesh^.tris;
  vertCnt := mesh^.vert_count;
  triCnt := mesh^.tri_count;

  SetLength(faceNormals, triCnt);
  for i := 0 to triCnt - 1 do begin
    v0 := pVerts[pTris[i].a];
    v1 := pVerts[pTris[i].b];
    v2 := pVerts[pTris[i].c];

    ux := v1.x - v0.x;
    uy := v1.y - v0.y;
    uz := v1.z - v0.z;
    vx := v2.x - v0.x;
    vy := v2.y - v0.y;
    vz := v2.z - v0.z;

    faceNormals[i].x := uy * vz - uz * vy;
    faceNormals[i].y := uz * vx - ux * vz;
    faceNormals[i].z := ux * vy - uy * vx;

    len := Sqrt(Sqr(faceNormals[i].x) + Sqr(faceNormals[i].y) + Sqr(faceNormals[i].z));
    if len > 1e-6 then begin
      faceNormals[i].x /= len;
      faceNormals[i].y /= len;
      faceNormals[i].z /= len;
    end;
  end;

  SetLength(vertTriHead, vertCnt);
  for i := 0 to vertCnt - 1 do begin
    vertTriHead[i] := -1;
  end;
  SetLength(triNext, triCnt * 3);

  for i := 0 to triCnt - 1 do begin
    idx[0] := pTris[i].a;
    idx[1] := pTris[i].b;
    idx[2] := pTris[i].c;
    for j := 0 to 2 do begin
      vIdx := idx[j];
      triNext[i * 3 + j] := vertTriHead[vIdx];
      vertTriHead[vIdx] := i * 3 + j;
    end;
  end;

  SetLength(interleaved_data, triCnt * 3 * 6);
  SetLength(split_indices, triCnt * 3);
  split_vert_cnt := 0;

  for i := 0 to triCnt - 1 do begin
    idx[0] := pTris[i].a;
    idx[1] := pTris[i].b;
    idx[2] := pTris[i].c;
    fn := faceNormals[i];

    for j := 0 to 2 do begin
      vIdx := idx[j];
      sumN.x := 0.0;
      sumN.y := 0.0;
      sumN.z := 0.0;

      curNode := vertTriHead[vIdx];
      while curNode <> -1 do begin
        otherTri := curNode div 3;
        dot := fn.x * faceNormals[otherTri].x + fn.y * faceNormals[otherTri].y + fn.z * faceNormals[otherTri].z;
        if dot >= COS_THRESHOLD then begin
          sumN.x += faceNormals[otherTri].x;
          sumN.y += faceNormals[otherTri].y;
          sumN.z += faceNormals[otherTri].z;
        end;
        curNode := triNext[curNode];
      end;

      len := Sqrt(Sqr(sumN.x) + Sqr(sumN.y) + Sqr(sumN.z));
      if len > 1e-6 then begin
        sumN.x /= len;
        sumN.y /= len;
        sumN.z /= len;
      end else begin
        sumN := fn;
      end;

      interleaved_data[split_vert_cnt * 6 + 0] := pVerts[vIdx].x * scale;
      interleaved_data[split_vert_cnt * 6 + 1] := pVerts[vIdx].y * scale;
      interleaved_data[split_vert_cnt * 6 + 2] := pVerts[vIdx].z * scale;
      interleaved_data[split_vert_cnt * 6 + 3] := sumN.x;
      interleaved_data[split_vert_cnt * 6 + 4] := sumN.y;
      interleaved_data[split_vert_cnt * 6 + 5] := sumN.z;

      split_indices[i * 3 + j] := split_vert_cnt;
      Inc(split_vert_cnt);
    end;
  end;
end;

constructor TManifold_Mesh.Create(drawfunc: TDrawFunc = nil);
const
  overhang = 4.0;
  blend_radius = 2.0;
  scale = 0.2;

  rm: TPipeValue = (o: 19.0; i: 16.0; l: 90.0);
  rb1: TPipeValue = (o: 13.0; i: 10.0; l: 45.0);
  rb2: TPipeValue = (o: 7.0; i: 4.0; l: 45.0);

var
  body: TPipe;
  fitting: TFiveClass;
begin
  inherited Create;
  mesh := nil;

  body := GetPipe(rm, 0.0, 0.0, 0.0, 0.0, overhang, True);
  body := AddPort(body, GetPipe(rb1, pi / 2, -5.0, -2.0, 5.0, overhang, False), blend_radius);
  body := AddPort(body, GetPipe(rb2, -pi / 2, -5.0, -2.0, 5.0, overhang, False), blend_radius);
  fitting := TFiveClass.five_difference(body.outer, body.inner, True, True);

  mesh := libfive_tree_render_mesh(fitting.obj, GetBound(48.0), 1.5);
  fitting.Free;

  BuildInterleavedBuffer(scale);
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
