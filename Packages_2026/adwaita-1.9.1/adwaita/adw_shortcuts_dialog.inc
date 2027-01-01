{$IFDEF read_interface}

type
  PAdwShortcutsDialog = ^TAdwShortcutsDialog;
  TAdwShortcutsDialog = record
    parent_instance: TAdwDialog;
  end;

  PAdwShortcutsDialogClass = ^TAdwShortcutsDialogClass;
  TAdwShortcutsDialogClass = record
    parent_class: TAdwDialogClass;
  end;

function adw_shortcuts_dialog_get_type: TGType; cdecl; external libadwaita;
function adw_shortcuts_dialog_new: PAdwDialog; cdecl; external libadwaita;
procedure adw_shortcuts_dialog_add(self: PAdwShortcutsDialog; section: PAdwShortcutsSection); cdecl; external libadwaita;

// === Konventiert am: 1-1-27 15:59:00 ===

function ADW_TYPE_SHORTCUTS_DIALOG: TGType;
function ADW_SHORTCUTS_DIALOG(obj: Pointer): PAdwShortcutsDialog;
function ADW_SHORTCUTS_DIALOG_CLASS(klass: Pointer): PAdwShortcutsDialogClass;
function ADW_IS_SHORTCUTS_DIALOG(obj: Pointer): Tgboolean;
function ADW_IS_SHORTCUTS_DIALOG_CLASS(klass: Pointer): Tgboolean;
function ADW_SHORTCUTS_DIALOG_GET_CLASS(obj: Pointer): PAdwShortcutsDialogClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_SHORTCUTS_DIALOG: TGType;
begin
  ADW_TYPE_SHORTCUTS_DIALOG := adw_shortcuts_dialog_get_type;
end;

function ADW_SHORTCUTS_DIALOG(obj: Pointer): PAdwShortcutsDialog;
begin
  Result := PAdwShortcutsDialog(g_type_check_instance_cast(obj, ADW_TYPE_SHORTCUTS_DIALOG));
end;

function ADW_SHORTCUTS_DIALOG_CLASS(klass: Pointer): PAdwShortcutsDialogClass;
begin
  Result := PAdwShortcutsDialogClass(g_type_check_class_cast(klass, ADW_TYPE_SHORTCUTS_DIALOG));
end;

function ADW_IS_SHORTCUTS_DIALOG(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_SHORTCUTS_DIALOG);
end;

function ADW_IS_SHORTCUTS_DIALOG_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_SHORTCUTS_DIALOG);
end;

function ADW_SHORTCUTS_DIALOG_GET_CLASS(obj: Pointer): PAdwShortcutsDialogClass;
begin
  Result := PAdwShortcutsDialogClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
