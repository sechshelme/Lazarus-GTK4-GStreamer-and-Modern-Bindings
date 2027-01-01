{$IFDEF read_interface}

type
  PAdwWrapLayout = ^TAdwWrapLayout;
  TAdwWrapLayout = record
    parent_instance: TGtkLayoutManager;
  end;

  PAdwWrapLayoutClass = ^TAdwWrapLayoutClass;
  TAdwWrapLayoutClass = record
    parent_class: TGtkLayoutManagerClass;
  end;

type
  PAdwJustifyMode = ^TAdwJustifyMode;
  TAdwJustifyMode = longint;

const
  ADW_JUSTIFY_NONE = 0;
  ADW_JUSTIFY_FILL = 1;
  ADW_JUSTIFY_SPREAD = 2;

type
  PAdwPackDirection = ^TAdwPackDirection;
  TAdwPackDirection = longint;

const
  ADW_PACK_START_TO_END = 0;
  ADW_PACK_END_TO_START = 1;

type
  PAdwWrapPolicy = ^TAdwWrapPolicy;
  TAdwWrapPolicy = longint;

const
  ADW_WRAP_MINIMUM = 0;
  ADW_WRAP_NATURAL = 1;

function adw_wrap_layout_get_type: TGType; cdecl; external libadwaita;
function adw_wrap_layout_new: PGtkLayoutManager; cdecl; external libadwaita;
function adw_wrap_layout_get_child_spacing(self: PAdwWrapLayout): longint; cdecl; external libadwaita;
procedure adw_wrap_layout_set_child_spacing(self: PAdwWrapLayout; child_spacing: longint); cdecl; external libadwaita;
function adw_wrap_layout_get_child_spacing_unit(self: PAdwWrapLayout): TAdwLengthUnit; cdecl; external libadwaita;
procedure adw_wrap_layout_set_child_spacing_unit(self: PAdwWrapLayout; unit_: TAdwLengthUnit); cdecl; external libadwaita;
function adw_wrap_layout_get_pack_direction(self: PAdwWrapLayout): TAdwPackDirection; cdecl; external libadwaita;
procedure adw_wrap_layout_set_pack_direction(self: PAdwWrapLayout; pack_direction: TAdwPackDirection); cdecl; external libadwaita;
function adw_wrap_layout_get_align(self: PAdwWrapLayout): Single; cdecl; external libadwaita;
procedure adw_wrap_layout_set_align(self: PAdwWrapLayout; align: Single); cdecl; external libadwaita;
function adw_wrap_layout_get_justify(self: PAdwWrapLayout): TAdwJustifyMode; cdecl; external libadwaita;
procedure adw_wrap_layout_set_justify(self: PAdwWrapLayout; justify: TAdwJustifyMode); cdecl; external libadwaita;
function adw_wrap_layout_get_justify_last_line(self: PAdwWrapLayout): Tgboolean; cdecl; external libadwaita;
procedure adw_wrap_layout_set_justify_last_line(self: PAdwWrapLayout; justify_last_line: Tgboolean); cdecl; external libadwaita;
function adw_wrap_layout_get_line_spacing(self: PAdwWrapLayout): longint; cdecl; external libadwaita;
procedure adw_wrap_layout_set_line_spacing(self: PAdwWrapLayout; line_spacing: longint); cdecl; external libadwaita;
function adw_wrap_layout_get_line_spacing_unit(self: PAdwWrapLayout): TAdwLengthUnit; cdecl; external libadwaita;
procedure adw_wrap_layout_set_line_spacing_unit(self: PAdwWrapLayout; unit_: TAdwLengthUnit); cdecl; external libadwaita;
function adw_wrap_layout_get_line_homogeneous(self: PAdwWrapLayout): Tgboolean; cdecl; external libadwaita;
procedure adw_wrap_layout_set_line_homogeneous(self: PAdwWrapLayout; homogeneous: Tgboolean); cdecl; external libadwaita;
function adw_wrap_layout_get_natural_line_length(self: PAdwWrapLayout): longint; cdecl; external libadwaita;
procedure adw_wrap_layout_set_natural_line_length(self: PAdwWrapLayout; natural_line_length: longint); cdecl; external libadwaita;
function adw_wrap_layout_get_natural_line_length_unit(self: PAdwWrapLayout): TAdwLengthUnit; cdecl; external libadwaita;
procedure adw_wrap_layout_set_natural_line_length_unit(self: PAdwWrapLayout; unit_: TAdwLengthUnit); cdecl; external libadwaita;
function adw_wrap_layout_get_wrap_reverse(self: PAdwWrapLayout): Tgboolean; cdecl; external libadwaita;
procedure adw_wrap_layout_set_wrap_reverse(self: PAdwWrapLayout; wrap_reverse: Tgboolean); cdecl; external libadwaita;
function adw_wrap_layout_get_wrap_policy(self: PAdwWrapLayout): TAdwWrapPolicy; cdecl; external libadwaita;
procedure adw_wrap_layout_set_wrap_policy(self: PAdwWrapLayout; wrap_policy: TAdwWrapPolicy); cdecl; external libadwaita;

// === Konventiert am: 1-1-27 16:01:00 ===

function ADW_TYPE_WRAP_LAYOUT: TGType;
function ADW_WRAP_LAYOUT(obj: Pointer): PAdwWrapLayout;
function ADW_WRAP_LAYOUT_CLASS(klass: Pointer): PAdwWrapLayoutClass;
function ADW_IS_WRAP_LAYOUT(obj: Pointer): Tgboolean;
function ADW_IS_WRAP_LAYOUT_CLASS(klass: Pointer): Tgboolean;
function ADW_WRAP_LAYOUT_GET_CLASS(obj: Pointer): PAdwWrapLayoutClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_WRAP_LAYOUT: TGType;
begin
  ADW_TYPE_WRAP_LAYOUT := adw_wrap_layout_get_type;
end;

function ADW_WRAP_LAYOUT(obj: Pointer): PAdwWrapLayout;
begin
  Result := PAdwWrapLayout(g_type_check_instance_cast(obj, ADW_TYPE_WRAP_LAYOUT));
end;

function ADW_WRAP_LAYOUT_CLASS(klass: Pointer): PAdwWrapLayoutClass;
begin
  Result := PAdwWrapLayoutClass(g_type_check_class_cast(klass, ADW_TYPE_WRAP_LAYOUT));
end;

function ADW_IS_WRAP_LAYOUT(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_WRAP_LAYOUT);
end;

function ADW_IS_WRAP_LAYOUT_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_WRAP_LAYOUT);
end;

function ADW_WRAP_LAYOUT_GET_CLASS(obj: Pointer): PAdwWrapLayoutClass;
begin
  Result := PAdwWrapLayoutClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
