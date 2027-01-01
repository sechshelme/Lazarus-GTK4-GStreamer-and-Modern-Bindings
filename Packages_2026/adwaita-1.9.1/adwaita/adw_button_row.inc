{$IFDEF read_interface}

type
  PAdwButtonRow = ^TAdwButtonRow;
  TAdwButtonRow = record
    parent_instance: TAdwPreferencesRow;
  end;

  PAdwButtonRowClass = ^TAdwButtonRowClass;
  TAdwButtonRowClass = record
    parent_class: TAdwPreferencesRowClass;
  end;

function adw_button_row_get_type: TGType; cdecl; external libadwaita;
function adw_button_row_new: PGtkWidget; cdecl; external libadwaita;
function adw_button_row_get_start_icon_name(self: PAdwButtonRow): Pchar; cdecl; external libadwaita;
procedure adw_button_row_set_start_icon_name(self: PAdwButtonRow; icon_name: Pchar); cdecl; external libadwaita;
function adw_button_row_get_end_icon_name(self: PAdwButtonRow): Pchar; cdecl; external libadwaita;
procedure adw_button_row_set_end_icon_name(self: PAdwButtonRow; icon_name: Pchar); cdecl; external libadwaita;

// === Konventiert am: 1-1-27 15:56:00 ===

function ADW_TYPE_BUTTON_ROW: TGType;
function ADW_BUTTON_ROW(obj: Pointer): PAdwButtonRow;
function ADW_BUTTON_ROW_CLASS(klass: Pointer): PAdwButtonRowClass;
function ADW_IS_BUTTON_ROW(obj: Pointer): Tgboolean;
function ADW_IS_BUTTON_ROW_CLASS(klass: Pointer): Tgboolean;
function ADW_BUTTON_ROW_GET_CLASS(obj: Pointer): PAdwButtonRowClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_BUTTON_ROW: TGType;
begin
  ADW_TYPE_BUTTON_ROW := adw_button_row_get_type;
end;

function ADW_BUTTON_ROW(obj: Pointer): PAdwButtonRow;
begin
  Result := PAdwButtonRow(g_type_check_instance_cast(obj, ADW_TYPE_BUTTON_ROW));
end;

function ADW_BUTTON_ROW_CLASS(klass: Pointer): PAdwButtonRowClass;
begin
  Result := PAdwButtonRowClass(g_type_check_class_cast(klass, ADW_TYPE_BUTTON_ROW));
end;

function ADW_IS_BUTTON_ROW(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_BUTTON_ROW);
end;

function ADW_IS_BUTTON_ROW_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_BUTTON_ROW);
end;

function ADW_BUTTON_ROW_GET_CLASS(obj: Pointer): PAdwButtonRowClass;
begin
  Result := PAdwButtonRowClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
