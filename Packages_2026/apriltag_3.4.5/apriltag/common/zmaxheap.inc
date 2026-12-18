{$IFDEF read_interface}

type
  Pzmaxheap_t = type Pointer;

  Pzmaxheap_iterator_t = ^Tzmaxheap_iterator_t;
  Tzmaxheap_iterator_t = record
    heap: Pzmaxheap_t;
    in_: longint;
    out_: longint;
  end;

  Tzmaxheap_vmap_func = procedure(p: Pointer); cdecl;

function zmaxheap_create(el_sz: Tsize_t): Pzmaxheap_t; cdecl; external libapriltag_utils;
procedure zmaxheap_vmap(heap: Pzmaxheap_t; f: Tzmaxheap_vmap_func); cdecl; external libapriltag_utils;
procedure zmaxheap_destroy(heap: Pzmaxheap_t); cdecl; external libapriltag_utils;
procedure zmaxheap_add(heap: Pzmaxheap_t; p: Pointer; v: single); cdecl; external libapriltag_utils;
function zmaxheap_size(heap: Pzmaxheap_t): longint; cdecl; external libapriltag_utils;
function zmaxheap_remove_max(heap: Pzmaxheap_t; p: Pointer; v: Psingle): longint; cdecl; external libapriltag_utils;

procedure zmaxheap_iterator_init(heap: Pzmaxheap_t; it: Pzmaxheap_iterator_t); cdecl; external libapriltag_utils;
function zmaxheap_iterator_next(it: Pzmaxheap_iterator_t; p: Pointer; v: Psingle): longint; cdecl; external libapriltag_utils;
function zmaxheap_iterator_next_volatile(it: Pzmaxheap_iterator_t; p: Pointer; v: Psingle): longint; cdecl; external libapriltag_utils;
procedure zmaxheap_iterator_remove(it: Pzmaxheap_iterator_t); cdecl; external libapriltag_utils;
procedure zmaxheap_iterator_finish(it: Pzmaxheap_iterator_t); cdecl; external libapriltag_utils;

{$ENDIF read_interface}

