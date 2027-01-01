{$IFDEF read_interface}

type
  TAdwSidebarSectionCreateItemFunc = function(item: Tgpointer; user_data: Tgpointer): PAdwSidebarItem; cdecl;

  PAdwSidebarSectionClass = ^TAdwSidebarSectionClass;
  TAdwSidebarSectionClass = record
    parent_class: TGObjectClass;
  end;

function adw_sidebar_section_get_type: TGType; cdecl; external libadwaita;
function adw_sidebar_section_new: PAdwSidebarSection; cdecl; external libadwaita;
function adw_sidebar_section_get_title(self: PAdwSidebarSection): Pchar; cdecl; external libadwaita;
procedure adw_sidebar_section_set_title(self: PAdwSidebarSection; title: Pchar); cdecl; external libadwaita;
function adw_sidebar_section_get_menu_model(self: PAdwSidebarSection): PGMenuModel; cdecl; external libadwaita;
procedure adw_sidebar_section_set_menu_model(self: PAdwSidebarSection; menu_model: PGMenuModel); cdecl; external libadwaita;
function adw_sidebar_section_get_items(self: PAdwSidebarSection): PGListModel; cdecl; external libadwaita;
function adw_sidebar_section_get_item(self: PAdwSidebarSection; index: Tguint): PAdwSidebarItem; cdecl; external libadwaita;
procedure adw_sidebar_section_append(self: PAdwSidebarSection; item: PAdwSidebarItem); cdecl; external libadwaita;
procedure adw_sidebar_section_prepend(self: PAdwSidebarSection; item: PAdwSidebarItem); cdecl; external libadwaita;
procedure adw_sidebar_section_insert(self: PAdwSidebarSection; item: PAdwSidebarItem; position: longint); cdecl; external libadwaita;
procedure adw_sidebar_section_remove(self: PAdwSidebarSection; item: PAdwSidebarItem); cdecl; external libadwaita;
procedure adw_sidebar_section_remove_all(self: PAdwSidebarSection); cdecl; external libadwaita;
procedure adw_sidebar_section_bind_model(self: PAdwSidebarSection; model: PGListModel; create_item_func: TAdwSidebarSectionCreateItemFunc; user_data: Tgpointer; user_data_free_func: TGDestroyNotify); cdecl; external libadwaita;
function adw_sidebar_section_get_sidebar(self: PAdwSidebarSection): PAdwSidebar; cdecl; external libadwaita;

// === Konventiert am: 1-1-27 16:00:00 ===

function ADW_TYPE_SIDEBAR_SECTION: TGType;
function ADW_SIDEBAR_SECTION(obj: Pointer): PAdwSidebarSection;
function ADW_SIDEBAR_SECTION_CLASS(klass: Pointer): PAdwSidebarSectionClass;
function ADW_IS_SIDEBAR_SECTION(obj: Pointer): Tgboolean;
function ADW_IS_SIDEBAR_SECTION_CLASS(klass: Pointer): Tgboolean;
function ADW_SIDEBAR_SECTION_GET_CLASS(obj: Pointer): PAdwSidebarSectionClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_SIDEBAR_SECTION: TGType;
begin
  ADW_TYPE_SIDEBAR_SECTION := adw_sidebar_section_get_type;
end;

function ADW_SIDEBAR_SECTION(obj: Pointer): PAdwSidebarSection;
begin
  Result := PAdwSidebarSection(g_type_check_instance_cast(obj, ADW_TYPE_SIDEBAR_SECTION));
end;

function ADW_SIDEBAR_SECTION_CLASS(klass: Pointer): PAdwSidebarSectionClass;
begin
  Result := PAdwSidebarSectionClass(g_type_check_class_cast(klass, ADW_TYPE_SIDEBAR_SECTION));
end;

function ADW_IS_SIDEBAR_SECTION(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_SIDEBAR_SECTION);
end;

function ADW_IS_SIDEBAR_SECTION_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_SIDEBAR_SECTION);
end;

function ADW_SIDEBAR_SECTION_GET_CLASS(obj: Pointer): PAdwSidebarSectionClass;
begin
  Result := PAdwSidebarSectionClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
