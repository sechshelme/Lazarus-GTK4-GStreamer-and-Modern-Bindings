{$IFDEF read_interface}

type
  PAdwSidebarMode = ^TAdwSidebarMode;
  TAdwSidebarMode = longint;

const
  ADW_SIDEBAR_MODE_SIDEBAR = 0;
  ADW_SIDEBAR_MODE_PAGE = 1;

type
  PAdwSidebar = ^TAdwSidebar;
  TAdwSidebar = record
    parent_instance: TGtkWidget;
  end;

  PAdwSidebarClass = ^TAdwSidebarClass;
  TAdwSidebarClass = record
    parent_class: TGtkWidgetClass;
  end;

function adw_sidebar_get_type: TGType; cdecl; external libadwaita;
function adw_sidebar_new: PGtkWidget; cdecl; external libadwaita;
function adw_sidebar_get_mode(self: PAdwSidebar): TAdwSidebarMode; cdecl; external libadwaita;
procedure adw_sidebar_set_mode(self: PAdwSidebar; mode: TAdwSidebarMode); cdecl; external libadwaita;
function adw_sidebar_get_selected(self: PAdwSidebar): Tguint; cdecl; external libadwaita;
procedure adw_sidebar_set_selected(self: PAdwSidebar; selected: Tguint); cdecl; external libadwaita;
function adw_sidebar_get_selected_item(self: PAdwSidebar): PAdwSidebarItem; cdecl; external libadwaita;
function adw_sidebar_get_filter(self: PAdwSidebar): PGtkFilter; cdecl; external libadwaita;
procedure adw_sidebar_set_filter(self: PAdwSidebar; filter: PGtkFilter); cdecl; external libadwaita;
function adw_sidebar_get_placeholder(self: PAdwSidebar): PGtkWidget; cdecl; external libadwaita;
procedure adw_sidebar_set_placeholder(self: PAdwSidebar; placeholder: PGtkWidget); cdecl; external libadwaita;
function adw_sidebar_get_items(self: PAdwSidebar): PGtkSelectionModel; cdecl; external libadwaita;
function adw_sidebar_get_sections(self: PAdwSidebar): PGListModel; cdecl; external libadwaita;
function adw_sidebar_get_item(self: PAdwSidebar; index: Tguint): PAdwSidebarItem; cdecl; external libadwaita;
function adw_sidebar_get_section(self: PAdwSidebar; index: Tguint): PAdwSidebarSection; cdecl; external libadwaita;
procedure adw_sidebar_append(self: PAdwSidebar; section: PAdwSidebarSection); cdecl; external libadwaita;
procedure adw_sidebar_prepend(self: PAdwSidebar; section: PAdwSidebarSection); cdecl; external libadwaita;
procedure adw_sidebar_insert(self: PAdwSidebar; section: PAdwSidebarSection; position: longint); cdecl; external libadwaita;
procedure adw_sidebar_remove(self: PAdwSidebar; section: PAdwSidebarSection); cdecl; external libadwaita;
procedure adw_sidebar_remove_all(self: PAdwSidebar); cdecl; external libadwaita;
procedure adw_sidebar_setup_drop_target(self: PAdwSidebar; actions: TGdkDragAction; types: PGType; n_types: Tgsize); cdecl; external libadwaita;
function adw_sidebar_get_drop_preload(self: PAdwSidebar): Tgboolean; cdecl; external libadwaita;
procedure adw_sidebar_set_drop_preload(self: PAdwSidebar; preload: Tgboolean); cdecl; external libadwaita;
function adw_sidebar_get_menu_model(self: PAdwSidebar): PGMenuModel; cdecl; external libadwaita;
procedure adw_sidebar_set_menu_model(self: PAdwSidebar; menu_model: PGMenuModel); cdecl; external libadwaita;

// === Konventiert am: 1-1-27 16:00:00 ===

function ADW_TYPE_SIDEBAR: TGType;
function ADW_SIDEBAR(obj: Pointer): PAdwSidebar;
function ADW_SIDEBAR_CLASS(klass: Pointer): PAdwSidebarClass;
function ADW_IS_SIDEBAR(obj: Pointer): Tgboolean;
function ADW_IS_SIDEBAR_CLASS(klass: Pointer): Tgboolean;
function ADW_SIDEBAR_GET_CLASS(obj: Pointer): PAdwSidebarClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_SIDEBAR: TGType;
begin
  ADW_TYPE_SIDEBAR := adw_sidebar_get_type;
end;

function ADW_SIDEBAR(obj: Pointer): PAdwSidebar;
begin
  Result := PAdwSidebar(g_type_check_instance_cast(obj, ADW_TYPE_SIDEBAR));
end;

function ADW_SIDEBAR_CLASS(klass: Pointer): PAdwSidebarClass;
begin
  Result := PAdwSidebarClass(g_type_check_class_cast(klass, ADW_TYPE_SIDEBAR));
end;

function ADW_IS_SIDEBAR(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_SIDEBAR);
end;

function ADW_IS_SIDEBAR_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_SIDEBAR);
end;

function ADW_SIDEBAR_GET_CLASS(obj: Pointer): PAdwSidebarClass;
begin
  Result := PAdwSidebarClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
