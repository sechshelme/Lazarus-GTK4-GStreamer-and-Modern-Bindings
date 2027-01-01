{$IFDEF read_interface}

type
  PAdwBottomSheet = ^TAdwBottomSheet;
  TAdwBottomSheet = record
    parent_instance: TGtkWidget;
  end;

  PAdwBottomSheetClass = ^TAdwBottomSheetClass;
  TAdwBottomSheetClass = record
    parent_class: TGtkWidgetClass;
  end;

function adw_bottom_sheet_get_type: TGType; cdecl; external libadwaita;
function adw_bottom_sheet_new: PGtkWidget; cdecl; external libadwaita;
function adw_bottom_sheet_get_content(self: PAdwBottomSheet): PGtkWidget; cdecl; external libadwaita;
procedure adw_bottom_sheet_set_content(self: PAdwBottomSheet; content: PGtkWidget); cdecl; external libadwaita;
function adw_bottom_sheet_get_sheet(self: PAdwBottomSheet): PGtkWidget; cdecl; external libadwaita;
procedure adw_bottom_sheet_set_sheet(self: PAdwBottomSheet; sheet: PGtkWidget); cdecl; external libadwaita;
function adw_bottom_sheet_get_bottom_bar(self: PAdwBottomSheet): PGtkWidget; cdecl; external libadwaita;
procedure adw_bottom_sheet_set_bottom_bar(self: PAdwBottomSheet; bottom_bar: PGtkWidget); cdecl; external libadwaita;
function adw_bottom_sheet_get_open(self: PAdwBottomSheet): Tgboolean; cdecl; external libadwaita;
procedure adw_bottom_sheet_set_open(self: PAdwBottomSheet; open: Tgboolean); cdecl; external libadwaita;
function adw_bottom_sheet_get_align(self: PAdwBottomSheet): Single; cdecl; external libadwaita;
procedure adw_bottom_sheet_set_align(self: PAdwBottomSheet; align: Single); cdecl; external libadwaita;
function adw_bottom_sheet_get_full_width(self: PAdwBottomSheet): Tgboolean; cdecl; external libadwaita;
procedure adw_bottom_sheet_set_full_width(self: PAdwBottomSheet; full_width: Tgboolean); cdecl; external libadwaita;
function adw_bottom_sheet_get_show_drag_handle(self: PAdwBottomSheet): Tgboolean; cdecl; external libadwaita;
procedure adw_bottom_sheet_set_show_drag_handle(self: PAdwBottomSheet; show_drag_handle: Tgboolean); cdecl; external libadwaita;
function adw_bottom_sheet_get_modal(self: PAdwBottomSheet): Tgboolean; cdecl; external libadwaita;
procedure adw_bottom_sheet_set_modal(self: PAdwBottomSheet; modal: Tgboolean); cdecl; external libadwaita;
function adw_bottom_sheet_get_can_open(self: PAdwBottomSheet): Tgboolean; cdecl; external libadwaita;
procedure adw_bottom_sheet_set_can_open(self: PAdwBottomSheet; can_open: Tgboolean); cdecl; external libadwaita;
function adw_bottom_sheet_get_can_close(self: PAdwBottomSheet): Tgboolean; cdecl; external libadwaita;
procedure adw_bottom_sheet_set_can_close(self: PAdwBottomSheet; can_close: Tgboolean); cdecl; external libadwaita;
function adw_bottom_sheet_get_sheet_height(self: PAdwBottomSheet): longint; cdecl; external libadwaita;
function adw_bottom_sheet_get_bottom_bar_height(self: PAdwBottomSheet): longint; cdecl; external libadwaita;
function adw_bottom_sheet_get_reveal_bottom_bar(self: PAdwBottomSheet): Tgboolean; cdecl; external libadwaita;
procedure adw_bottom_sheet_set_reveal_bottom_bar(self: PAdwBottomSheet; reveal: Tgboolean); cdecl; external libadwaita;

// === Konventiert am: 1-1-27 15:56:00 ===

function ADW_TYPE_BOTTOM_SHEET: TGType;
function ADW_BOTTOM_SHEET(obj: Pointer): PAdwBottomSheet;
function ADW_BOTTOM_SHEET_CLASS(klass: Pointer): PAdwBottomSheetClass;
function ADW_IS_BOTTOM_SHEET(obj: Pointer): Tgboolean;
function ADW_IS_BOTTOM_SHEET_CLASS(klass: Pointer): Tgboolean;
function ADW_BOTTOM_SHEET_GET_CLASS(obj: Pointer): PAdwBottomSheetClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_BOTTOM_SHEET: TGType;
begin
  ADW_TYPE_BOTTOM_SHEET := adw_bottom_sheet_get_type;
end;

function ADW_BOTTOM_SHEET(obj: Pointer): PAdwBottomSheet;
begin
  Result := PAdwBottomSheet(g_type_check_instance_cast(obj, ADW_TYPE_BOTTOM_SHEET));
end;

function ADW_BOTTOM_SHEET_CLASS(klass: Pointer): PAdwBottomSheetClass;
begin
  Result := PAdwBottomSheetClass(g_type_check_class_cast(klass, ADW_TYPE_BOTTOM_SHEET));
end;

function ADW_IS_BOTTOM_SHEET(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_BOTTOM_SHEET);
end;

function ADW_IS_BOTTOM_SHEET_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_BOTTOM_SHEET);
end;

function ADW_BOTTOM_SHEET_GET_CLASS(obj: Pointer): PAdwBottomSheetClass;
begin
  Result := PAdwBottomSheetClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
