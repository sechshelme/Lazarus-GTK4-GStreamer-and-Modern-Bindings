{$IFDEF read_interface}

type
  PAdwInlineViewSwitcherDisplayMode = ^TAdwInlineViewSwitcherDisplayMode;
  TAdwInlineViewSwitcherDisplayMode = longint;

const
  ADW_INLINE_VIEW_SWITCHER_LABELS = 0;
  ADW_INLINE_VIEW_SWITCHER_ICONS = 1;
  ADW_INLINE_VIEW_SWITCHER_BOTH = 2;

type
  PAdwInlineViewSwitcher = ^TAdwInlineViewSwitcher;
  TAdwInlineViewSwitcher = record
    parent_instance: TGtkWidget;
  end;

  PAdwInlineViewSwitcherClass = ^TAdwInlineViewSwitcherClass;
  TAdwInlineViewSwitcherClass = record
    parent_class: TGtkWidgetClass;
  end;

function adw_inline_view_switcher_get_type: TGType; cdecl; external libadwaita;
function adw_inline_view_switcher_new: PGtkWidget; cdecl; external libadwaita;
function adw_inline_view_switcher_get_stack(self: PAdwInlineViewSwitcher): PAdwViewStack; cdecl; external libadwaita;
procedure adw_inline_view_switcher_set_stack(self: PAdwInlineViewSwitcher; stack: PAdwViewStack); cdecl; external libadwaita;
function adw_inline_view_switcher_get_display_mode(self: PAdwInlineViewSwitcher): TAdwInlineViewSwitcherDisplayMode; cdecl; external libadwaita;
procedure adw_inline_view_switcher_set_display_mode(self: PAdwInlineViewSwitcher; mode: TAdwInlineViewSwitcherDisplayMode); cdecl; external libadwaita;
function adw_inline_view_switcher_get_homogeneous(self: PAdwInlineViewSwitcher): Tgboolean; cdecl; external libadwaita;
procedure adw_inline_view_switcher_set_homogeneous(self: PAdwInlineViewSwitcher; homogeneous: Tgboolean); cdecl; external libadwaita;
function adw_inline_view_switcher_get_can_shrink(self: PAdwInlineViewSwitcher): Tgboolean; cdecl; external libadwaita;
procedure adw_inline_view_switcher_set_can_shrink(self: PAdwInlineViewSwitcher; can_shrink: Tgboolean); cdecl; external libadwaita;

// === Konventiert am: 1-1-27 15:56:00 ===

function ADW_TYPE_INLINE_VIEW_SWITCHER: TGType;
function ADW_INLINE_VIEW_SWITCHER(obj: Pointer): PAdwInlineViewSwitcher;
function ADW_INLINE_VIEW_SWITCHER_CLASS(klass: Pointer): PAdwInlineViewSwitcherClass;
function ADW_IS_INLINE_VIEW_SWITCHER(obj: Pointer): Tgboolean;
function ADW_IS_INLINE_VIEW_SWITCHER_CLASS(klass: Pointer): Tgboolean;
function ADW_INLINE_VIEW_SWITCHER_GET_CLASS(obj: Pointer): PAdwInlineViewSwitcherClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_INLINE_VIEW_SWITCHER: TGType;
begin
  ADW_TYPE_INLINE_VIEW_SWITCHER := adw_inline_view_switcher_get_type;
end;

function ADW_INLINE_VIEW_SWITCHER(obj: Pointer): PAdwInlineViewSwitcher;
begin
  Result := PAdwInlineViewSwitcher(g_type_check_instance_cast(obj, ADW_TYPE_INLINE_VIEW_SWITCHER));
end;

function ADW_INLINE_VIEW_SWITCHER_CLASS(klass: Pointer): PAdwInlineViewSwitcherClass;
begin
  Result := PAdwInlineViewSwitcherClass(g_type_check_class_cast(klass, ADW_TYPE_INLINE_VIEW_SWITCHER));
end;

function ADW_IS_INLINE_VIEW_SWITCHER(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_INLINE_VIEW_SWITCHER);
end;

function ADW_IS_INLINE_VIEW_SWITCHER_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_INLINE_VIEW_SWITCHER);
end;

function ADW_INLINE_VIEW_SWITCHER_GET_CLASS(obj: Pointer): PAdwInlineViewSwitcherClass;
begin
  Result := PAdwInlineViewSwitcherClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
