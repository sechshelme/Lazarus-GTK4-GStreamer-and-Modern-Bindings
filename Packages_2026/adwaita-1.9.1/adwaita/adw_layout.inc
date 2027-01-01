{$IFDEF read_interface}

type
  PAdwLayout = ^TAdwLayout;
  TAdwLayout = record
    parent_instance: TGObject;
  end;

  PAdwLayoutClass = ^TAdwLayoutClass;
  TAdwLayoutClass = record
    parent_class: TGObjectClass;
  end;

function adw_layout_get_type: TGType; cdecl; external libadwaita;
function adw_layout_new(content: PGtkWidget): PAdwLayout; cdecl; external libadwaita;
function adw_layout_get_content(self: PAdwLayout): PGtkWidget; cdecl; external libadwaita;
function adw_layout_get_name(self: PAdwLayout): Pchar; cdecl; external libadwaita;
procedure adw_layout_set_name(self: PAdwLayout; name: Pchar); cdecl; external libadwaita;

// === Konventiert am: 1-1-27 15:56:00 ===

function ADW_TYPE_LAYOUT: TGType;
function ADW_LAYOUT(obj: Pointer): PAdwLayout;
function ADW_LAYOUT_CLASS(klass: Pointer): PAdwLayoutClass;
function ADW_IS_LAYOUT(obj: Pointer): Tgboolean;
function ADW_IS_LAYOUT_CLASS(klass: Pointer): Tgboolean;
function ADW_LAYOUT_GET_CLASS(obj: Pointer): PAdwLayoutClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_LAYOUT: TGType;
begin
  ADW_TYPE_LAYOUT := adw_layout_get_type;
end;

function ADW_LAYOUT(obj: Pointer): PAdwLayout;
begin
  Result := PAdwLayout(g_type_check_instance_cast(obj, ADW_TYPE_LAYOUT));
end;

function ADW_LAYOUT_CLASS(klass: Pointer): PAdwLayoutClass;
begin
  Result := PAdwLayoutClass(g_type_check_class_cast(klass, ADW_TYPE_LAYOUT));
end;

function ADW_IS_LAYOUT(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_LAYOUT);
end;

function ADW_IS_LAYOUT_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_LAYOUT);
end;

function ADW_LAYOUT_GET_CLASS(obj: Pointer): PAdwLayoutClass;
begin
  Result := PAdwLayoutClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
