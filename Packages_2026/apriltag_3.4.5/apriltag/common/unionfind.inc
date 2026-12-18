{$IFDEF read_interface}


type
  Punionfind_t = ^Tunionfind_t;
  Tunionfind_t = record
    maxid: Tuint32_t;
    parent: Puint32_t;
    size: Puint32_t;
  end;

function unionfind_create(maxid: Tuint32_t): Punionfind_t;
procedure unionfind_destroy(uf: Punionfind_t);
function unionfind_get_representative(uf: Punionfind_t; id: Tuint32_t): Tuint32_t;
function unionfind_get_set_size(uf: Punionfind_t; id: Tuint32_t): Tuint32_t;
function unionfind_connect(uf: Punionfind_t; aid, bid: Tuint32_t): Tuint32_t;

// === Konventiert am: 12-9-26 17:28:36 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}

function unionfind_create(maxid: Tuint32_t): Punionfind_t;
var
  uf: Punionfind_t;
begin
  uf := Punionfind_t(calloc(1, SizeOf(Tunionfind_t)));
  uf^.maxid := maxid;
  uf^.parent := Puint32_t(malloc((maxid + 1) * SizeOf(Tuint32_t) * 2));
  memset(uf^.parent, $ff, (maxid + 1) * SizeOf(Tuint32_t));
  uf^.size := uf^.parent + (maxid + 1);
  memset(uf^.size, 0, (maxid + 1) * SizeOf(Tuint32_t));
  Result := uf;
end;

procedure unionfind_destroy(uf: Punionfind_t);
begin
  free(uf^.parent);
  free(uf);
end;

function unionfind_get_representative(uf: Punionfind_t; id: Tuint32_t): Tuint32_t;
var
  root: Tuint32_t;
  tmp: Tuint32_t;
begin
  root := uf^.parent[id];
  if root = $ffffffff then begin
    uf^.parent[id] := id;
    Exit(id);
  end;

  while uf^.parent[root] <> root do begin
    root := uf^.parent[root];
  end;

  while uf^.parent[id] <> root do begin
    tmp := uf^.parent[id];
    uf^.parent[id] := root;
    id := tmp;
  end;

  Result := root;
end;

function unionfind_get_set_size(uf: Punionfind_t; id: Tuint32_t): Tuint32_t;
var
  repid: Tuint32_t;
begin
  repid := unionfind_get_representative(uf, id);
  Result := uf^.size[repid] + 1;
end;

function unionfind_connect(uf: Punionfind_t; aid, bid: Tuint32_t): Tuint32_t;
var
  aroot, broot: Tuint32_t;
  asize, bsize: Tuint32_t;
begin
  aroot := unionfind_get_representative(uf, aid);
  broot := unionfind_get_representative(uf, bid);

  if aroot = broot then begin
    Exit(aroot);
  end;

  asize := uf^.size[aroot] + 1;
  bsize := uf^.size[broot] + 1;

  if asize > bsize then begin
    uf^.parent[broot] := aroot;
    uf^.size[aroot] := uf^.size[aroot] + bsize;
    Result := aroot;
  end else begin
    uf^.parent[aroot] := broot;
    uf^.size[broot] := uf^.size[broot] + asize;
    Result := broot;
  end;
end;


{$ENDIF read_implementation}

