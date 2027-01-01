{$IFDEF read_interface}

type
  PAdwToggle = ^TAdwToggle;
  TAdwToggle = record
    parent_instance: TGObject;
  end;

  PAdwToggleClass = ^TAdwToggleClass;
  TAdwToggleClass = record
    parent_class: TGObjectClass;
  end;

function adw_toggle_get_type: TGType; cdecl; external libadwaita;
function adw_toggle_new: PAdwToggle; cdecl; external libadwaita;
function adw_toggle_get_name(self: PAdwToggle): Pchar; cdecl; external libadwaita;
procedure adw_toggle_set_name(self: PAdwToggle; name: Pchar); cdecl; external libadwaita;
function adw_toggle_get_label(self: PAdwToggle): Pchar; cdecl; external libadwaita;
procedure adw_toggle_set_label(self: PAdwToggle; label_: Pchar); cdecl; external libadwaita;
function adw_toggle_get_use_underline(self: PAdwToggle): Tgboolean; cdecl; external libadwaita;
procedure adw_toggle_set_use_underline(self: PAdwToggle; use_underline: Tgboolean); cdecl; external libadwaita;
function adw_toggle_get_icon_name(self: PAdwToggle): Pchar; cdecl; external libadwaita;
procedure adw_toggle_set_icon_name(self: PAdwToggle; icon_name: Pchar); cdecl; external libadwaita;
function adw_toggle_get_tooltip(self: PAdwToggle): Pchar; cdecl; external libadwaita;
procedure adw_toggle_set_tooltip(self: PAdwToggle; tooltip: Pchar); cdecl; external libadwaita;
function adw_toggle_get_description(self: PAdwToggle): Pchar; cdecl; external libadwaita;
procedure adw_toggle_set_description(self: PAdwToggle; description: Pchar); cdecl; external libadwaita;
function adw_toggle_get_child(self: PAdwToggle): PGtkWidget; cdecl; external libadwaita;
procedure adw_toggle_set_child(self: PAdwToggle; child: PGtkWidget); cdecl; external libadwaita;
function adw_toggle_get_enabled(self: PAdwToggle): Tgboolean; cdecl; external libadwaita;
procedure adw_toggle_set_enabled(self: PAdwToggle; enabled: Tgboolean); cdecl; external libadwaita;
function adw_toggle_get_index(self: PAdwToggle): Tguint; cdecl; external libadwaita;

type
  PAdwToggleGroup = ^TAdwToggleGroup;
  TAdwToggleGroup = record
    parent_instance: TGtkWidget;
  end;

  PAdwToggleGroupClass = ^TAdwToggleGroupClass;
  TAdwToggleGroupClass = record
    parent_class: TGtkWidgetClass;
  end;

function adw_toggle_group_get_type: TGType; cdecl; external libadwaita;
function adw_toggle_group_new: PGtkWidget; cdecl; external libadwaita;
procedure adw_toggle_group_add(self: PAdwToggleGroup; toggle: PAdwToggle); cdecl; external libadwaita;
procedure adw_toggle_group_remove(self: PAdwToggleGroup; toggle: PAdwToggle); cdecl; external libadwaita;
procedure adw_toggle_group_remove_all(self: PAdwToggleGroup); cdecl; external libadwaita;
function adw_toggle_group_get_toggle(self: PAdwToggleGroup; index: Tguint): PAdwToggle; cdecl; external libadwaita;
function adw_toggle_group_get_toggle_by_name(self: PAdwToggleGroup; name: Pchar): PAdwToggle; cdecl; external libadwaita;
function adw_toggle_group_get_n_toggles(self: PAdwToggleGroup): Tguint; cdecl; external libadwaita;
function adw_toggle_group_get_active(self: PAdwToggleGroup): Tguint; cdecl; external libadwaita;
procedure adw_toggle_group_set_active(self: PAdwToggleGroup; active: Tguint); cdecl; external libadwaita;
function adw_toggle_group_get_active_name(self: PAdwToggleGroup): Pchar; cdecl; external libadwaita;
procedure adw_toggle_group_set_active_name(self: PAdwToggleGroup; name: Pchar); cdecl; external libadwaita;
function adw_toggle_group_get_homogeneous(self: PAdwToggleGroup): Tgboolean; cdecl; external libadwaita;
procedure adw_toggle_group_set_homogeneous(self: PAdwToggleGroup; homogeneous: Tgboolean); cdecl; external libadwaita;
function adw_toggle_group_get_can_shrink(self: PAdwToggleGroup): Tgboolean; cdecl; external libadwaita;
procedure adw_toggle_group_set_can_shrink(self: PAdwToggleGroup; can_shrink: Tgboolean); cdecl; external libadwaita;
function adw_toggle_group_get_toggles(self: PAdwToggleGroup): PGtkSelectionModel; cdecl; external libadwaita;

// === Konventiert am: 1-1-27 16:00:00 ===

function ADW_TYPE_TOGGLE: TGType;
function ADW_TOGGLE(obj: Pointer): PAdwToggle;
function ADW_TOGGLE_CLASS(klass: Pointer): PAdwToggleClass;
function ADW_IS_TOGGLE(obj: Pointer): Tgboolean;
function ADW_IS_TOGGLE_CLASS(klass: Pointer): Tgboolean;
function ADW_TOGGLE_GET_CLASS(obj: Pointer): PAdwToggleClass;

function ADW_TYPE_TOGGLE_GROUP: TGType;
function ADW_TOGGLE_GROUP(obj: Pointer): PAdwToggleGroup;
function ADW_TOGGLE_GROUP_CLASS(klass: Pointer): PAdwToggleGroupClass;
function ADW_IS_TOGGLE_GROUP(obj: Pointer): Tgboolean;
function ADW_IS_TOGGLE_GROUP_CLASS(klass: Pointer): Tgboolean;
function ADW_TOGGLE_GROUP_GET_CLASS(obj: Pointer): PAdwToggleGroupClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_TOGGLE: TGType;
begin
  ADW_TYPE_TOGGLE := adw_toggle_get_type;
end;

function ADW_TOGGLE(obj: Pointer): PAdwToggle;
begin
  Result := PAdwToggle(g_type_check_instance_cast(obj, ADW_TYPE_TOGGLE));
end;

function ADW_TOGGLE_CLASS(klass: Pointer): PAdwToggleClass;
begin
  Result := PAdwToggleClass(g_type_check_class_cast(klass, ADW_TYPE_TOGGLE));
end;

function ADW_IS_TOGGLE(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_TOGGLE);
end;

function ADW_IS_TOGGLE_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_TOGGLE);
end;

function ADW_TOGGLE_GET_CLASS(obj: Pointer): PAdwToggleClass;
begin
  Result := PAdwToggleClass(PGTypeInstance(obj)^.g_class);
end;

function ADW_TYPE_TOGGLE_GROUP: TGType;
begin
  ADW_TYPE_TOGGLE_GROUP := adw_toggle_group_get_type;
end;

function ADW_TOGGLE_GROUP(obj: Pointer): PAdwToggleGroup;
begin
  Result := PAdwToggleGroup(g_type_check_instance_cast(obj, ADW_TYPE_TOGGLE_GROUP));
end;

function ADW_TOGGLE_GROUP_CLASS(klass: Pointer): PAdwToggleGroupClass;
begin
  Result := PAdwToggleGroupClass(g_type_check_class_cast(klass, ADW_TYPE_TOGGLE_GROUP));
end;

function ADW_IS_TOGGLE_GROUP(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_TOGGLE_GROUP);
end;

function ADW_IS_TOGGLE_GROUP_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_TOGGLE_GROUP);
end;

function ADW_TOGGLE_GROUP_GET_CLASS(obj: Pointer): PAdwToggleGroupClass;
begin
  Result := PAdwToggleGroupClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
