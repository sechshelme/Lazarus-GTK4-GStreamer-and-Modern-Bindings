{$IFDEF read_interface}

type
  PAdwViewSwitcherSidebar = ^TAdwViewSwitcherSidebar;
  TAdwViewSwitcherSidebar = record
    parent_instance: TGtkWidget;
  end;

  PAdwViewSwitcherSidebarClass = ^TAdwViewSwitcherSidebarClass;
  TAdwViewSwitcherSidebarClass = record
    parent_class: TGtkWidgetClass;
  end;

function adw_view_switcher_sidebar_get_type: TGType; cdecl; external libadwaita;
function adw_view_switcher_sidebar_new: PGtkWidget; cdecl; external libadwaita;
function adw_view_switcher_sidebar_get_stack(self: PAdwViewSwitcherSidebar): PAdwViewStack; cdecl; external libadwaita;
procedure adw_view_switcher_sidebar_set_stack(self: PAdwViewSwitcherSidebar; stack: PAdwViewStack); cdecl; external libadwaita;
function adw_view_switcher_sidebar_get_mode(self: PAdwViewSwitcherSidebar): TAdwSidebarMode; cdecl; external libadwaita;
procedure adw_view_switcher_sidebar_set_mode(self: PAdwViewSwitcherSidebar; mode: TAdwSidebarMode); cdecl; external libadwaita;
function adw_view_switcher_sidebar_get_filter(self: PAdwViewSwitcherSidebar): PGtkFilter; cdecl; external libadwaita;
procedure adw_view_switcher_sidebar_set_filter(self: PAdwViewSwitcherSidebar; filter: PGtkFilter); cdecl; external libadwaita;
function adw_view_switcher_sidebar_get_placeholder(self: PAdwViewSwitcherSidebar): PGtkWidget; cdecl; external libadwaita;
procedure adw_view_switcher_sidebar_set_placeholder(self: PAdwViewSwitcherSidebar; placeholder: PGtkWidget); cdecl; external libadwaita;

// === Konventiert am: 1-1-27 16:01:00 ===

function ADW_TYPE_VIEW_SWITCHER_SIDEBAR: TGType;
function ADW_VIEW_SWITCHER_SIDEBAR(obj: Pointer): PAdwViewSwitcherSidebar;
function ADW_VIEW_SWITCHER_SIDEBAR_CLASS(klass: Pointer): PAdwViewSwitcherSidebarClass;
function ADW_IS_VIEW_SWITCHER_SIDEBAR(obj: Pointer): Tgboolean;
function ADW_IS_VIEW_SWITCHER_SIDEBAR_CLASS(klass: Pointer): Tgboolean;
function ADW_VIEW_SWITCHER_SIDEBAR_GET_CLASS(obj: Pointer): PAdwViewSwitcherSidebarClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_VIEW_SWITCHER_SIDEBAR: TGType;
begin
  ADW_TYPE_VIEW_SWITCHER_SIDEBAR := adw_view_switcher_sidebar_get_type;
end;

function ADW_VIEW_SWITCHER_SIDEBAR(obj: Pointer): PAdwViewSwitcherSidebar;
begin
  Result := PAdwViewSwitcherSidebar(g_type_check_instance_cast(obj, ADW_TYPE_VIEW_SWITCHER_SIDEBAR));
end;

function ADW_VIEW_SWITCHER_SIDEBAR_CLASS(klass: Pointer): PAdwViewSwitcherSidebarClass;
begin
  Result := PAdwViewSwitcherSidebarClass(g_type_check_class_cast(klass, ADW_TYPE_VIEW_SWITCHER_SIDEBAR));
end;

function ADW_IS_VIEW_SWITCHER_SIDEBAR(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_VIEW_SWITCHER_SIDEBAR);
end;

function ADW_IS_VIEW_SWITCHER_SIDEBAR_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_VIEW_SWITCHER_SIDEBAR);
end;

function ADW_VIEW_SWITCHER_SIDEBAR_GET_CLASS(obj: Pointer): PAdwViewSwitcherSidebarClass;
begin
  Result := PAdwViewSwitcherSidebarClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
