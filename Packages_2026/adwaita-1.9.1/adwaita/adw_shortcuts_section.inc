{$IFDEF read_interface}

type
  PAdwShortcutsSection = ^TAdwShortcutsSection;
  TAdwShortcutsSection = record
    parent_instance: TGObject;
  end;

  PAdwShortcutsSectionClass = ^TAdwShortcutsSectionClass;
  TAdwShortcutsSectionClass = record
    parent_class: TGObjectClass;
  end;

function adw_shortcuts_section_get_type: TGType; cdecl; external libadwaita;
function adw_shortcuts_section_new(title: Pchar): PAdwShortcutsSection; cdecl; external libadwaita;
function adw_shortcuts_section_get_title(self: PAdwShortcutsSection): Pchar; cdecl; external libadwaita;
procedure adw_shortcuts_section_set_title(self: PAdwShortcutsSection; title: Pchar); cdecl; external libadwaita;
procedure adw_shortcuts_section_add(self: PAdwShortcutsSection; item: PAdwShortcutsItem); cdecl; external libadwaita;

// === Konventiert am: 1-1-27 15:59:00 ===

function ADW_TYPE_SHORTCUTS_SECTION: TGType;
function ADW_SHORTCUTS_SECTION(obj: Pointer): PAdwShortcutsSection;
function ADW_SHORTCUTS_SECTION_CLASS(klass: Pointer): PAdwShortcutsSectionClass;
function ADW_IS_SHORTCUTS_SECTION(obj: Pointer): Tgboolean;
function ADW_IS_SHORTCUTS_SECTION_CLASS(klass: Pointer): Tgboolean;
function ADW_SHORTCUTS_SECTION_GET_CLASS(obj: Pointer): PAdwShortcutsSectionClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_SHORTCUTS_SECTION: TGType;
begin
  ADW_TYPE_SHORTCUTS_SECTION := adw_shortcuts_section_get_type;
end;

function ADW_SHORTCUTS_SECTION(obj: Pointer): PAdwShortcutsSection;
begin
  Result := PAdwShortcutsSection(g_type_check_instance_cast(obj, ADW_TYPE_SHORTCUTS_SECTION));
end;

function ADW_SHORTCUTS_SECTION_CLASS(klass: Pointer): PAdwShortcutsSectionClass;
begin
  Result := PAdwShortcutsSectionClass(g_type_check_class_cast(klass, ADW_TYPE_SHORTCUTS_SECTION));
end;

function ADW_IS_SHORTCUTS_SECTION(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_SHORTCUTS_SECTION);
end;

function ADW_IS_SHORTCUTS_SECTION_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_SHORTCUTS_SECTION);
end;

function ADW_SHORTCUTS_SECTION_GET_CLASS(obj: Pointer): PAdwShortcutsSectionClass;
begin
  Result := PAdwShortcutsSectionClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
