{$IFDEF read_interface}

type
  PAdwShortcutsItem = ^TAdwShortcutsItem;
  TAdwShortcutsItem = record
    parent_instance: TGObject;
  end;

  PAdwShortcutsItemClass = ^TAdwShortcutsItemClass;
  TAdwShortcutsItemClass = record
    parent_class: TGObjectClass;
  end;

function adw_shortcuts_item_get_type: TGType; cdecl; external libadwaita;
function adw_shortcuts_item_new(title: Pchar; accelerator: Pchar): PAdwShortcutsItem; cdecl; external libadwaita;
function adw_shortcuts_item_new_from_action(title: Pchar; action_name: Pchar): PAdwShortcutsItem; cdecl; external libadwaita;
function adw_shortcuts_item_get_title(self: PAdwShortcutsItem): Pchar; cdecl; external libadwaita;
procedure adw_shortcuts_item_set_title(self: PAdwShortcutsItem; title: Pchar); cdecl; external libadwaita;
function adw_shortcuts_item_get_subtitle(self: PAdwShortcutsItem): Pchar; cdecl; external libadwaita;
procedure adw_shortcuts_item_set_subtitle(self: PAdwShortcutsItem; subtitle: Pchar); cdecl; external libadwaita;
function adw_shortcuts_item_get_accelerator(self: PAdwShortcutsItem): Pchar; cdecl; external libadwaita;
procedure adw_shortcuts_item_set_accelerator(self: PAdwShortcutsItem; accelerator: Pchar); cdecl; external libadwaita;
function adw_shortcuts_item_get_action_name(self: PAdwShortcutsItem): Pchar; cdecl; external libadwaita;
procedure adw_shortcuts_item_set_action_name(self: PAdwShortcutsItem; action_name: Pchar); cdecl; external libadwaita;
function adw_shortcuts_item_get_direction(self: PAdwShortcutsItem): TGtkTextDirection; cdecl; external libadwaita;
procedure adw_shortcuts_item_set_direction(self: PAdwShortcutsItem; direction: TGtkTextDirection); cdecl; external libadwaita;

// === Konventiert am: 1-1-27 15:59:00 ===

function ADW_TYPE_SHORTCUTS_ITEM: TGType;
function ADW_SHORTCUTS_ITEM(obj: Pointer): PAdwShortcutsItem;
function ADW_SHORTCUTS_ITEM_CLASS(klass: Pointer): PAdwShortcutsItemClass;
function ADW_IS_SHORTCUTS_ITEM(obj: Pointer): Tgboolean;
function ADW_IS_SHORTCUTS_ITEM_CLASS(klass: Pointer): Tgboolean;
function ADW_SHORTCUTS_ITEM_GET_CLASS(obj: Pointer): PAdwShortcutsItemClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_SHORTCUTS_ITEM: TGType;
begin
  ADW_TYPE_SHORTCUTS_ITEM := adw_shortcuts_item_get_type;
end;

function ADW_SHORTCUTS_ITEM(obj: Pointer): PAdwShortcutsItem;
begin
  Result := PAdwShortcutsItem(g_type_check_instance_cast(obj, ADW_TYPE_SHORTCUTS_ITEM));
end;

function ADW_SHORTCUTS_ITEM_CLASS(klass: Pointer): PAdwShortcutsItemClass;
begin
  Result := PAdwShortcutsItemClass(g_type_check_class_cast(klass, ADW_TYPE_SHORTCUTS_ITEM));
end;

function ADW_IS_SHORTCUTS_ITEM(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_SHORTCUTS_ITEM);
end;

function ADW_IS_SHORTCUTS_ITEM_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_SHORTCUTS_ITEM);
end;

function ADW_SHORTCUTS_ITEM_GET_CLASS(obj: Pointer): PAdwShortcutsItemClass;
begin
  Result := PAdwShortcutsItemClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
