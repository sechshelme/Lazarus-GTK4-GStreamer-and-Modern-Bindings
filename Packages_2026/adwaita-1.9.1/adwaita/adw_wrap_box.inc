{$IFDEF read_interface}

type
  PAdwWrapBox = ^TAdwWrapBox;
  TAdwWrapBox = record
    parent_instance: TGtkWidget;
  end;

  PAdwWrapBoxClass = ^TAdwWrapBoxClass;
  TAdwWrapBoxClass = record
    parent_class: TGtkWidgetClass;
  end;

function adw_wrap_box_get_type: TGType; cdecl; external libadwaita;
function adw_wrap_box_new: PGtkWidget; cdecl; external libadwaita;
function adw_wrap_box_get_child_spacing(self: PAdwWrapBox): longint; cdecl; external libadwaita;
procedure adw_wrap_box_set_child_spacing(self: PAdwWrapBox; child_spacing: longint); cdecl; external libadwaita;
function adw_wrap_box_get_child_spacing_unit(self: PAdwWrapBox): TAdwLengthUnit; cdecl; external libadwaita;
procedure adw_wrap_box_set_child_spacing_unit(self: PAdwWrapBox; unit_: TAdwLengthUnit); cdecl; external libadwaita;
function adw_wrap_box_get_pack_direction(self: PAdwWrapBox): TAdwPackDirection; cdecl; external libadwaita;
procedure adw_wrap_box_set_pack_direction(self: PAdwWrapBox; pack_direction: TAdwPackDirection); cdecl; external libadwaita;
function adw_wrap_box_get_align(self: PAdwWrapBox): Single; cdecl; external libadwaita;
procedure adw_wrap_box_set_align(self: PAdwWrapBox; align: Single); cdecl; external libadwaita;
function adw_wrap_box_get_justify(self: PAdwWrapBox): TAdwJustifyMode; cdecl; external libadwaita;
procedure adw_wrap_box_set_justify(self: PAdwWrapBox; justify: TAdwJustifyMode); cdecl; external libadwaita;
function adw_wrap_box_get_justify_last_line(self: PAdwWrapBox): Tgboolean; cdecl; external libadwaita;
procedure adw_wrap_box_set_justify_last_line(self: PAdwWrapBox; justify_last_line: Tgboolean); cdecl; external libadwaita;
function adw_wrap_box_get_line_spacing(self: PAdwWrapBox): longint; cdecl; external libadwaita;
procedure adw_wrap_box_set_line_spacing(self: PAdwWrapBox; line_spacing: longint); cdecl; external libadwaita;
function adw_wrap_box_get_line_spacing_unit(self: PAdwWrapBox): TAdwLengthUnit; cdecl; external libadwaita;
procedure adw_wrap_box_set_line_spacing_unit(self: PAdwWrapBox; unit_: TAdwLengthUnit); cdecl; external libadwaita;
function adw_wrap_box_get_line_homogeneous(self: PAdwWrapBox): Tgboolean; cdecl; external libadwaita;
procedure adw_wrap_box_set_line_homogeneous(self: PAdwWrapBox; homogeneous: Tgboolean); cdecl; external libadwaita;
function adw_wrap_box_get_natural_line_length(self: PAdwWrapBox): longint; cdecl; external libadwaita;
procedure adw_wrap_box_set_natural_line_length(self: PAdwWrapBox; natural_line_length: longint); cdecl; external libadwaita;
function adw_wrap_box_get_natural_line_length_unit(self: PAdwWrapBox): TAdwLengthUnit; cdecl; external libadwaita;
procedure adw_wrap_box_set_natural_line_length_unit(self: PAdwWrapBox; unit_: TAdwLengthUnit); cdecl; external libadwaita;
function adw_wrap_box_get_wrap_reverse(self: PAdwWrapBox): Tgboolean; cdecl; external libadwaita;
procedure adw_wrap_box_set_wrap_reverse(self: PAdwWrapBox; wrap_reverse: Tgboolean); cdecl; external libadwaita;
function adw_wrap_box_get_wrap_policy(self: PAdwWrapBox): TAdwWrapPolicy; cdecl; external libadwaita;
procedure adw_wrap_box_set_wrap_policy(self: PAdwWrapBox; wrap_policy: TAdwWrapPolicy); cdecl; external libadwaita;
procedure adw_wrap_box_insert_child_after(self: PAdwWrapBox; child: PGtkWidget; sibling: PGtkWidget); cdecl; external libadwaita;
procedure adw_wrap_box_reorder_child_after(self: PAdwWrapBox; child: PGtkWidget; sibling: PGtkWidget); cdecl; external libadwaita;
procedure adw_wrap_box_append(self: PAdwWrapBox; child: PGtkWidget); cdecl; external libadwaita;
procedure adw_wrap_box_prepend(self: PAdwWrapBox; child: PGtkWidget); cdecl; external libadwaita;
procedure adw_wrap_box_remove(self: PAdwWrapBox; child: PGtkWidget); cdecl; external libadwaita;
procedure adw_wrap_box_remove_all(self: PAdwWrapBox); cdecl; external libadwaita;

// === Konventiert am: 1-1-27 16:01:00 ===

function ADW_TYPE_WRAP_BOX: TGType;
function ADW_WRAP_BOX(obj: Pointer): PAdwWrapBox;
function ADW_WRAP_BOX_CLASS(klass: Pointer): PAdwWrapBoxClass;
function ADW_IS_WRAP_BOX(obj: Pointer): Tgboolean;
function ADW_IS_WRAP_BOX_CLASS(klass: Pointer): Tgboolean;
function ADW_WRAP_BOX_GET_CLASS(obj: Pointer): PAdwWrapBoxClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_WRAP_BOX: TGType;
begin
  ADW_TYPE_WRAP_BOX := adw_wrap_box_get_type;
end;

function ADW_WRAP_BOX(obj: Pointer): PAdwWrapBox;
begin
  Result := PAdwWrapBox(g_type_check_instance_cast(obj, ADW_TYPE_WRAP_BOX));
end;

function ADW_WRAP_BOX_CLASS(klass: Pointer): PAdwWrapBoxClass;
begin
  Result := PAdwWrapBoxClass(g_type_check_class_cast(klass, ADW_TYPE_WRAP_BOX));
end;

function ADW_IS_WRAP_BOX(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_WRAP_BOX);
end;

function ADW_IS_WRAP_BOX_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_WRAP_BOX);
end;

function ADW_WRAP_BOX_GET_CLASS(obj: Pointer): PAdwWrapBoxClass;
begin
  Result := PAdwWrapBoxClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
