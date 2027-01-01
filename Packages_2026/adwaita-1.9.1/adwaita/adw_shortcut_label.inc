{$IFDEF read_interface}

type
  PAdwShortcutLabel = ^TAdwShortcutLabel;
  TAdwShortcutLabel = record
    parent_instance: TGtkWidget;
  end;

  PAdwShortcutLabelClass = ^TAdwShortcutLabelClass;
  TAdwShortcutLabelClass = record
    parent_class: TGtkWidgetClass;
  end;

function adw_shortcut_label_get_type: TGType; cdecl; external libadwaita;
function adw_shortcut_label_new(accelerator: Pchar): PGtkWidget; cdecl; external libadwaita;
function adw_shortcut_label_get_accelerator(self: PAdwShortcutLabel): Pchar; cdecl; external libadwaita;
procedure adw_shortcut_label_set_accelerator(self: PAdwShortcutLabel; accelerator: Pchar); cdecl; external libadwaita;
function adw_shortcut_label_get_disabled_text(self: PAdwShortcutLabel): Pchar; cdecl; external libadwaita;
procedure adw_shortcut_label_set_disabled_text(self: PAdwShortcutLabel; disabled_text: Pchar); cdecl; external libadwaita;

// === Konventiert am: 1-1-27 15:59:00 ===

function ADW_TYPE_SHORTCUT_LABEL: TGType;
function ADW_SHORTCUT_LABEL(obj: Pointer): PAdwShortcutLabel;
function ADW_SHORTCUT_LABEL_CLASS(klass: Pointer): PAdwShortcutLabelClass;
function ADW_IS_SHORTCUT_LABEL(obj: Pointer): Tgboolean;
function ADW_IS_SHORTCUT_LABEL_CLASS(klass: Pointer): Tgboolean;
function ADW_SHORTCUT_LABEL_GET_CLASS(obj: Pointer): PAdwShortcutLabelClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_SHORTCUT_LABEL: TGType;
begin
  ADW_TYPE_SHORTCUT_LABEL := adw_shortcut_label_get_type;
end;

function ADW_SHORTCUT_LABEL(obj: Pointer): PAdwShortcutLabel;
begin
  Result := PAdwShortcutLabel(g_type_check_instance_cast(obj, ADW_TYPE_SHORTCUT_LABEL));
end;

function ADW_SHORTCUT_LABEL_CLASS(klass: Pointer): PAdwShortcutLabelClass;
begin
  Result := PAdwShortcutLabelClass(g_type_check_class_cast(klass, ADW_TYPE_SHORTCUT_LABEL));
end;

function ADW_IS_SHORTCUT_LABEL(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_SHORTCUT_LABEL);
end;

function ADW_IS_SHORTCUT_LABEL_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_SHORTCUT_LABEL);
end;

function ADW_SHORTCUT_LABEL_GET_CLASS(obj: Pointer): PAdwShortcutLabelClass;
begin
  Result := PAdwShortcutLabelClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
