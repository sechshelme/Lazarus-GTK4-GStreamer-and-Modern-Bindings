{$IFDEF read_interface}

type
  PAdwSidebarSection = ^TAdwSidebarSection;
  TAdwSidebarSection = record
    parent_instance: TGObject;
  end;

type
  PAdwSidebarItem = ^TAdwSidebarItem;
  TAdwSidebarItem = record
    parent_instance: TGObject;
  end;

  PAdwSidebarItemClass = ^TAdwSidebarItemClass;
  TAdwSidebarItemClass = record
    parent_class: TGObjectClass;
    padding: array[0..3] of Tgpointer;
  end;

function adw_sidebar_item_get_type: TGType; cdecl; external libadwaita;
function adw_sidebar_item_new(title: Pchar): PAdwSidebarItem; cdecl; external libadwaita;
function adw_sidebar_item_get_title(self: PAdwSidebarItem): Pchar; cdecl; external libadwaita;
procedure adw_sidebar_item_set_title(self: PAdwSidebarItem; title: Pchar); cdecl; external libadwaita;
function adw_sidebar_item_get_subtitle(self: PAdwSidebarItem): Pchar; cdecl; external libadwaita;
procedure adw_sidebar_item_set_subtitle(self: PAdwSidebarItem; subtitle: Pchar); cdecl; external libadwaita;
function adw_sidebar_item_get_use_underline(self: PAdwSidebarItem): Tgboolean; cdecl; external libadwaita;
procedure adw_sidebar_item_set_use_underline(self: PAdwSidebarItem; use_underline: Tgboolean); cdecl; external libadwaita;
function adw_sidebar_item_get_icon_name(self: PAdwSidebarItem): Pchar; cdecl; external libadwaita;
procedure adw_sidebar_item_set_icon_name(self: PAdwSidebarItem; icon_name: Pchar); cdecl; external libadwaita;
function adw_sidebar_item_get_icon_paintable(self: PAdwSidebarItem): PGdkPaintable; cdecl; external libadwaita;
procedure adw_sidebar_item_set_icon_paintable(self: PAdwSidebarItem; paintable: PGdkPaintable); cdecl; external libadwaita;
function adw_sidebar_item_get_tooltip(self: PAdwSidebarItem): Pchar; cdecl; external libadwaita;
procedure adw_sidebar_item_set_tooltip(self: PAdwSidebarItem; tooltip: Pchar); cdecl; external libadwaita;
function adw_sidebar_item_get_suffix(self: PAdwSidebarItem): PGtkWidget; cdecl; external libadwaita;
procedure adw_sidebar_item_set_suffix(self: PAdwSidebarItem; suffix: PGtkWidget); cdecl; external libadwaita;
function adw_sidebar_item_get_visible(self: PAdwSidebarItem): Tgboolean; cdecl; external libadwaita;
procedure adw_sidebar_item_set_visible(self: PAdwSidebarItem; visible: Tgboolean); cdecl; external libadwaita;
function adw_sidebar_item_get_enabled(self: PAdwSidebarItem): Tgboolean; cdecl; external libadwaita;
procedure adw_sidebar_item_set_enabled(self: PAdwSidebarItem; enabled: Tgboolean); cdecl; external libadwaita;
function adw_sidebar_item_get_drag_motion_activate(self: PAdwSidebarItem): Tgboolean; cdecl; external libadwaita;
procedure adw_sidebar_item_set_drag_motion_activate(self: PAdwSidebarItem; drag_motion_activate: Tgboolean); cdecl; external libadwaita;
function adw_sidebar_item_get_section(self: PAdwSidebarItem): PAdwSidebarSection; cdecl; external libadwaita;
function adw_sidebar_item_get_index(self: PAdwSidebarItem): Tguint; cdecl; external libadwaita;
function adw_sidebar_item_get_section_index(self: PAdwSidebarItem): Tguint; cdecl; external libadwaita;

// === Konventiert am: 1-1-27 15:44:00 ===

function ADW_TYPE_SIDEBAR_ITEM: TGType;
function ADW_SIDEBAR_ITEM(obj: Pointer): PAdwSidebarItem;
function ADW_SIDEBAR_ITEM_CLASS(klass: Pointer): PAdwSidebarItemClass;
function ADW_IS_SIDEBAR_ITEM(obj: Pointer): Tgboolean;
function ADW_IS_SIDEBAR_ITEM_CLASS(klass: Pointer): Tgboolean;
function ADW_SIDEBAR_ITEM_GET_CLASS(obj: Pointer): PAdwSidebarItemClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_SIDEBAR_ITEM: TGType;
begin
  ADW_TYPE_SIDEBAR_ITEM := adw_sidebar_item_get_type;
end;

function ADW_SIDEBAR_ITEM(obj: Pointer): PAdwSidebarItem;
begin
  Result := PAdwSidebarItem(g_type_check_instance_cast(obj, ADW_TYPE_SIDEBAR_ITEM));
end;

function ADW_SIDEBAR_ITEM_CLASS(klass: Pointer): PAdwSidebarItemClass;
begin
  Result := PAdwSidebarItemClass(g_type_check_class_cast(klass, ADW_TYPE_SIDEBAR_ITEM));
end;

function ADW_IS_SIDEBAR_ITEM(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_SIDEBAR_ITEM);
end;

function ADW_IS_SIDEBAR_ITEM_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_SIDEBAR_ITEM);
end;

function ADW_SIDEBAR_ITEM_GET_CLASS(obj: Pointer): PAdwSidebarItemClass;
begin
  Result := PAdwSidebarItemClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
