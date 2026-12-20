

  {$IFDEF read_struct}
type
  PPGtkWidget = ^PGtkWidget;
  PGtkWidget = ^TGtkWidget;

  PGtkAllocation = ^TGtkAllocation;
  TGtkAllocation = TGdkRectangle;

  TGtkTickCallback = function(widget: PGtkWidget; frame_clock: PGdkFrameClock; user_data: Tgpointer): Tgboolean; cdecl;

  PGtkRequisition = ^TGtkRequisition;
  TGtkRequisition = record
    width: longint;
    height: longint;
  end;

  PGtkWidgetPrivate = type Pointer;
  PGtkWidgetClassPrivate = type Pointer;

  TGtkWidget = record
    parent_instance: TGInitiallyUnowned;
    priv: PGtkWidgetPrivate;
  end;

  PGtkWidgetClass = ^TGtkWidgetClass;
  TGtkWidgetClass = record
    parent_class: TGInitiallyUnownedClass;
    show: procedure(widget: PGtkWidget); cdecl;
    hide: procedure(widget: PGtkWidget); cdecl;
    map: procedure(widget: PGtkWidget); cdecl;
    unmap: procedure(widget: PGtkWidget); cdecl;
    realize: procedure(widget: PGtkWidget); cdecl;
    unrealize: procedure(widget: PGtkWidget); cdecl;
    root: procedure(widget: PGtkWidget); cdecl;
    unroot: procedure(widget: PGtkWidget); cdecl;
    size_allocate: procedure(widget: PGtkWidget; width: longint; height: longint; baseline: longint); cdecl;
    state_flags_changed: procedure(widget: PGtkWidget; previous_state_flags: TGtkStateFlags); cdecl;
    direction_changed: procedure(widget: PGtkWidget; previous_direction: TGtkTextDirection); cdecl;
    get_request_mode: function(widget: PGtkWidget): TGtkSizeRequestMode; cdecl;
    measure: procedure(widget: PGtkWidget; orientation: TGtkOrientation; for_size: longint; minimum: Plongint; natural: Plongint; minimum_baseline: Plongint; natural_baseline: Plongint); cdecl;
    mnemonic_activate: function(widget: PGtkWidget; group_cycling: Tgboolean): Tgboolean; cdecl;
    grab_focus: function(widget: PGtkWidget): Tgboolean; cdecl;
    focus: function(widget: PGtkWidget; direction: TGtkDirectionType): Tgboolean; cdecl;
    set_focus_child: procedure(widget: PGtkWidget; child: PGtkWidget); cdecl;
    move_focus: procedure(widget: PGtkWidget; direction: TGtkDirectionType); cdecl;
    keynav_failed: function(widget: PGtkWidget; direction: TGtkDirectionType): Tgboolean; cdecl;
    query_tooltip: function(widget: PGtkWidget; x: longint; y: longint; keyboard_tooltip: Tgboolean; tooltip: PGtkTooltip): Tgboolean; cdecl;
    compute_expand: procedure(widget: PGtkWidget; hexpand_p: Pgboolean; vexpand_p: Pgboolean); cdecl;
    css_changed: procedure(widget: PGtkWidget; change: PGtkCssStyleChange); cdecl;
    system_setting_changed: procedure(widget: PGtkWidget; settings: TGtkSystemSetting); cdecl;
    snapshot: procedure(widget: PGtkWidget; snapshot: PGtkSnapshot); cdecl;
    contains: function(widget: PGtkWidget; x: double; y: double): Tgboolean; cdecl;
    priv: PGtkWidgetClassPrivate;
    padding: array[0..7] of Tgpointer;
  end;
  {$ENDIF read_struct}

{$IFDEF read_function}
function gtk_widget_get_type: TGType; cdecl; external libgtk4;
procedure gtk_widget_unparent(widget: PGtkWidget); cdecl; external libgtk4;
procedure gtk_widget_show(widget: PGtkWidget); cdecl; external libgtk4; deprecated;
procedure gtk_widget_hide(widget: PGtkWidget); cdecl; external libgtk4; deprecated;
procedure gtk_widget_map(widget: PGtkWidget); cdecl; external libgtk4;
procedure gtk_widget_unmap(widget: PGtkWidget); cdecl; external libgtk4;
procedure gtk_widget_realize(widget: PGtkWidget); cdecl; external libgtk4;
procedure gtk_widget_unrealize(widget: PGtkWidget); cdecl; external libgtk4;
procedure gtk_widget_queue_draw(widget: PGtkWidget); cdecl; external libgtk4;
procedure gtk_widget_queue_resize(widget: PGtkWidget); cdecl; external libgtk4;
procedure gtk_widget_queue_allocate(widget: PGtkWidget); cdecl; external libgtk4;
function gtk_widget_get_frame_clock(widget: PGtkWidget): PGdkFrameClock; cdecl; external libgtk4;
procedure gtk_widget_size_allocate(widget: PGtkWidget; allocation: PGtkAllocation; baseline: longint); cdecl; external libgtk4;
procedure gtk_widget_allocate(widget: PGtkWidget; width: longint; height: longint; baseline: longint; transform: PGskTransform); cdecl; external libgtk4;
function gtk_widget_get_request_mode(widget: PGtkWidget): TGtkSizeRequestMode; cdecl; external libgtk4;
procedure gtk_widget_measure(widget: PGtkWidget; orientation: TGtkOrientation; for_size: longint; minimum: Plongint; natural: Plongint;
  minimum_baseline: Plongint; natural_baseline: Plongint); cdecl; external libgtk4;
procedure gtk_widget_get_preferred_size(widget: PGtkWidget; minimum_size: PGtkRequisition; natural_size: PGtkRequisition); cdecl; external libgtk4;
procedure gtk_widget_set_layout_manager(widget: PGtkWidget; layout_manager: PGtkLayoutManager); cdecl; external libgtk4;
function gtk_widget_get_layout_manager(widget: PGtkWidget): PGtkLayoutManager; cdecl; external libgtk4;
procedure gtk_widget_class_set_layout_manager_type(widget_class: PGtkWidgetClass; _type: TGType); cdecl; external libgtk4;
function gtk_widget_class_get_layout_manager_type(widget_class: PGtkWidgetClass): TGType; cdecl; external libgtk4;
procedure gtk_widget_class_add_binding(widget_class: PGtkWidgetClass; keyval: Tguint; mods: TGdkModifierType; callback: TGtkShortcutFunc; format_string: pchar); cdecl; varargs; external libgtk4;
procedure gtk_widget_class_add_binding_signal(widget_class: PGtkWidgetClass; keyval: Tguint; mods: TGdkModifierType; signal: pchar; format_string: pchar); cdecl; varargs; external libgtk4;
procedure gtk_widget_class_add_binding_action(widget_class: PGtkWidgetClass; keyval: Tguint; mods: TGdkModifierType; action_name: pchar; format_string: pchar); cdecl; varargs; external libgtk4;
procedure gtk_widget_class_add_shortcut(widget_class: PGtkWidgetClass; shortcut: PGtkShortcut); cdecl; external libgtk4;
procedure gtk_widget_class_set_activate_signal(widget_class: PGtkWidgetClass; signal_id: Tguint); cdecl; external libgtk4;
procedure gtk_widget_class_set_activate_signal_from_name(widget_class: PGtkWidgetClass; signal_name: pchar); cdecl; external libgtk4;
function gtk_widget_class_get_activate_signal(widget_class: PGtkWidgetClass): Tguint; cdecl; external libgtk4;
function gtk_widget_mnemonic_activate(widget: PGtkWidget; group_cycling: Tgboolean): Tgboolean; cdecl; external libgtk4;
function gtk_widget_activate(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
procedure gtk_widget_set_can_focus(widget: PGtkWidget; can_focus: Tgboolean); cdecl; external libgtk4;
function gtk_widget_get_can_focus(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
procedure gtk_widget_set_focusable(widget: PGtkWidget; focusable: Tgboolean); cdecl; external libgtk4;
function gtk_widget_get_focusable(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
function gtk_widget_has_focus(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
function gtk_widget_is_focus(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
function gtk_widget_has_visible_focus(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
function gtk_widget_grab_focus(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
procedure gtk_widget_set_focus_on_click(widget: PGtkWidget; focus_on_click: Tgboolean); cdecl; external libgtk4;
function gtk_widget_get_focus_on_click(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
procedure gtk_widget_set_can_target(widget: PGtkWidget; can_target: Tgboolean); cdecl; external libgtk4;
function gtk_widget_get_can_target(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
function gtk_widget_has_default(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
procedure gtk_widget_set_receives_default(widget: PGtkWidget; receives_default: Tgboolean); cdecl; external libgtk4;
function gtk_widget_get_receives_default(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
procedure gtk_widget_set_name(widget: PGtkWidget; name: pchar); cdecl; external libgtk4;
function gtk_widget_get_name(widget: PGtkWidget): pchar; cdecl; external libgtk4;
procedure gtk_widget_set_state_flags(widget: PGtkWidget; flags: TGtkStateFlags; clear: Tgboolean); cdecl; external libgtk4;
procedure gtk_widget_unset_state_flags(widget: PGtkWidget; flags: TGtkStateFlags); cdecl; external libgtk4;
function gtk_widget_get_state_flags(widget: PGtkWidget): TGtkStateFlags; cdecl; external libgtk4;
procedure gtk_widget_set_sensitive(widget: PGtkWidget; sensitive: Tgboolean); cdecl; external libgtk4;
function gtk_widget_get_sensitive(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
function gtk_widget_is_sensitive(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
procedure gtk_widget_set_visible(widget: PGtkWidget; visible: Tgboolean); cdecl; external libgtk4;
function gtk_widget_get_visible(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
function gtk_widget_is_visible(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
function gtk_widget_is_drawable(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
function gtk_widget_get_realized(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
function gtk_widget_get_mapped(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
procedure gtk_widget_set_parent(widget: PGtkWidget; parent: PGtkWidget); cdecl; external libgtk4;
function gtk_widget_get_parent(widget: PGtkWidget): PGtkWidget; cdecl; external libgtk4;
function gtk_widget_get_root(widget: PGtkWidget): PGtkRoot; cdecl; external libgtk4;
function gtk_widget_get_native(widget: PGtkWidget): PGtkNative; cdecl; external libgtk4;
procedure gtk_widget_set_child_visible(widget: PGtkWidget; child_visible: Tgboolean); cdecl; external libgtk4;
function gtk_widget_get_child_visible(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
function gtk_widget_get_allocated_width(widget: PGtkWidget): longint; cdecl; external libgtk4; deprecated;
function gtk_widget_get_allocated_height(widget: PGtkWidget): longint; cdecl; external libgtk4; deprecated;
function gtk_widget_get_allocated_baseline(widget: PGtkWidget): longint; cdecl; external libgtk4; deprecated;
procedure gtk_widget_get_allocation(widget: PGtkWidget; allocation: PGtkAllocation); cdecl; external libgtk4; deprecated;
function gtk_widget_compute_transform(widget: PGtkWidget; target: PGtkWidget; out_transform: Pgraphene_matrix_t): Tgboolean; cdecl; external libgtk4;
function gtk_widget_compute_bounds(widget: PGtkWidget; target: PGtkWidget; out_bounds: Pgraphene_rect_t): Tgboolean; cdecl; external libgtk4;
function gtk_widget_compute_point(widget: PGtkWidget; target: PGtkWidget; point: Pgraphene_point_t; out_point: Pgraphene_point_t): Tgboolean; cdecl; external libgtk4;
function gtk_widget_get_width(widget: PGtkWidget): longint; cdecl; external libgtk4;
function gtk_widget_get_height(widget: PGtkWidget): longint; cdecl; external libgtk4;
function gtk_widget_get_baseline(widget: PGtkWidget): longint; cdecl; external libgtk4;
function gtk_widget_get_size(widget: PGtkWidget; orientation: TGtkOrientation): longint; cdecl; external libgtk4;
function gtk_widget_child_focus(widget: PGtkWidget; direction: TGtkDirectionType): Tgboolean; cdecl; external libgtk4;
function gtk_widget_keynav_failed(widget: PGtkWidget; direction: TGtkDirectionType): Tgboolean; cdecl; external libgtk4;
procedure gtk_widget_error_bell(widget: PGtkWidget); cdecl; external libgtk4;
procedure gtk_widget_set_size_request(widget: PGtkWidget; width: longint; height: longint); cdecl; external libgtk4;
procedure gtk_widget_get_size_request(widget: PGtkWidget; width: Plongint; height: Plongint); cdecl; external libgtk4;
procedure gtk_widget_set_opacity(widget: PGtkWidget; opacity: double); cdecl; external libgtk4;
function gtk_widget_get_opacity(widget: PGtkWidget): double; cdecl; external libgtk4;
procedure gtk_widget_set_overflow(widget: PGtkWidget; overflow: TGtkOverflow); cdecl; external libgtk4;
function gtk_widget_get_overflow(widget: PGtkWidget): TGtkOverflow; cdecl; external libgtk4;
function gtk_widget_get_ancestor(widget: PGtkWidget; widget_type: TGType): PGtkWidget; cdecl; external libgtk4;
function gtk_widget_get_scale_factor(widget: PGtkWidget): longint; cdecl; external libgtk4;
function gtk_widget_get_display(widget: PGtkWidget): PGdkDisplay; cdecl; external libgtk4;
function gtk_widget_get_settings(widget: PGtkWidget): PGtkSettings; cdecl; external libgtk4;
function gtk_widget_get_clipboard(widget: PGtkWidget): PGdkClipboard; cdecl; external libgtk4;
function gtk_widget_get_primary_clipboard(widget: PGtkWidget): PGdkClipboard; cdecl; external libgtk4;

function gtk_widget_get_hexpand(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
procedure gtk_widget_set_hexpand(widget: PGtkWidget; expand: Tgboolean); cdecl; external libgtk4;
function gtk_widget_get_hexpand_set(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
procedure gtk_widget_set_hexpand_set(widget: PGtkWidget; set_: Tgboolean); cdecl; external libgtk4;
function gtk_widget_get_vexpand(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
procedure gtk_widget_set_vexpand(widget: PGtkWidget; expand: Tgboolean); cdecl; external libgtk4;
function gtk_widget_get_vexpand_set(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
procedure gtk_widget_set_vexpand_set(widget: PGtkWidget; set_: Tgboolean); cdecl; external libgtk4;
function gtk_widget_compute_expand(widget: PGtkWidget; orientation: TGtkOrientation): Tgboolean; cdecl; external libgtk4;

function gtk_widget_get_halign(widget: PGtkWidget): TGtkAlign; cdecl; external libgtk4;
procedure gtk_widget_set_halign(widget: PGtkWidget; align: TGtkAlign); cdecl; external libgtk4;
function gtk_widget_get_valign(widget: PGtkWidget): TGtkAlign; cdecl; external libgtk4;
procedure gtk_widget_set_valign(widget: PGtkWidget; align: TGtkAlign); cdecl; external libgtk4;
function gtk_widget_get_margin_start(widget: PGtkWidget): longint; cdecl; external libgtk4;
procedure gtk_widget_set_margin_start(widget: PGtkWidget; margin: longint); cdecl; external libgtk4;
function gtk_widget_get_margin_end(widget: PGtkWidget): longint; cdecl; external libgtk4;
procedure gtk_widget_set_margin_end(widget: PGtkWidget; margin: longint); cdecl; external libgtk4;
function gtk_widget_get_margin_top(widget: PGtkWidget): longint; cdecl; external libgtk4;
procedure gtk_widget_set_margin_top(widget: PGtkWidget; margin: longint); cdecl; external libgtk4;
function gtk_widget_get_margin_bottom(widget: PGtkWidget): longint; cdecl; external libgtk4;
procedure gtk_widget_set_margin_bottom(widget: PGtkWidget; margin: longint); cdecl; external libgtk4;
function gtk_widget_is_ancestor(widget: PGtkWidget; ancestor: PGtkWidget): Tgboolean; cdecl; external libgtk4;
function gtk_widget_translate_coordinates(src_widget: PGtkWidget; dest_widget: PGtkWidget; src_x: double; src_y: double; dest_x: Pdouble;
  dest_y: Pdouble): Tgboolean; cdecl; external libgtk4; deprecated;
function gtk_widget_contains(widget: PGtkWidget; x: double; y: double): Tgboolean; cdecl; external libgtk4;
function gtk_widget_pick(widget: PGtkWidget; x: double; y: double; flags: TGtkPickFlags): PGtkWidget; cdecl; external libgtk4;
procedure gtk_widget_add_controller(widget: PGtkWidget; controller: PGtkEventController); cdecl; external libgtk4;
procedure gtk_widget_remove_controller(widget: PGtkWidget; controller: PGtkEventController); cdecl; external libgtk4;
function gtk_widget_create_pango_context(widget: PGtkWidget): PPangoContext; cdecl; external libgtk4;
function gtk_widget_get_pango_context(widget: PGtkWidget): PPangoContext; cdecl; external libgtk4;
procedure gtk_widget_set_font_options(widget: PGtkWidget; options: Pcairo_font_options_t); cdecl; external libgtk4; deprecated;
function gtk_widget_get_font_options(widget: PGtkWidget): Pcairo_font_options_t; cdecl; external libgtk4; deprecated;
function gtk_widget_create_pango_layout(widget: PGtkWidget; text: pchar): PPangoLayout; cdecl; external libgtk4;

procedure gtk_widget_set_direction(widget: PGtkWidget; dir: TGtkTextDirection); cdecl; external libgtk4;
function gtk_widget_get_direction(widget: PGtkWidget): TGtkTextDirection; cdecl; external libgtk4;
procedure gtk_widget_set_default_direction(dir: TGtkTextDirection); cdecl; external libgtk4;
function gtk_widget_get_default_direction: TGtkTextDirection; cdecl; external libgtk4;
procedure gtk_widget_set_cursor(widget: PGtkWidget; cursor: PGdkCursor); cdecl; external libgtk4;
procedure gtk_widget_set_cursor_from_name(widget: PGtkWidget; name: pchar); cdecl; external libgtk4;
function gtk_widget_get_cursor(widget: PGtkWidget): PGdkCursor; cdecl; external libgtk4;
function gtk_widget_list_mnemonic_labels(widget: PGtkWidget): PGList; cdecl; external libgtk4;
procedure gtk_widget_add_mnemonic_label(widget: PGtkWidget; _label: PGtkWidget); cdecl; external libgtk4;
procedure gtk_widget_remove_mnemonic_label(widget: PGtkWidget; _label: PGtkWidget); cdecl; external libgtk4;
procedure gtk_widget_trigger_tooltip_query(widget: PGtkWidget); cdecl; external libgtk4;
procedure gtk_widget_set_tooltip_text(widget: PGtkWidget; text: pchar); cdecl; external libgtk4;
function gtk_widget_get_tooltip_text(widget: PGtkWidget): pchar; cdecl; external libgtk4;
procedure gtk_widget_set_tooltip_markup(widget: PGtkWidget; markup: pchar); cdecl; external libgtk4;
function gtk_widget_get_tooltip_markup(widget: PGtkWidget): pchar; cdecl; external libgtk4;
procedure gtk_widget_set_has_tooltip(widget: PGtkWidget; has_tooltip: Tgboolean); cdecl; external libgtk4;
function gtk_widget_get_has_tooltip(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
function gtk_requisition_get_type: TGType; cdecl; external libgtk4;
function gtk_requisition_new: PGtkRequisition; cdecl; external libgtk4;
function gtk_requisition_copy(requisition: PGtkRequisition): PGtkRequisition; cdecl; external libgtk4;
procedure gtk_requisition_free(requisition: PGtkRequisition); cdecl; external libgtk4;
function gtk_widget_in_destruction(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
function gtk_widget_get_style_context(widget: PGtkWidget): PGtkStyleContext; cdecl; external libgtk4; deprecated;
procedure gtk_widget_class_set_css_name(widget_class: PGtkWidgetClass; name: pchar); cdecl; external libgtk4;
function gtk_widget_class_get_css_name(widget_class: PGtkWidgetClass): pchar; cdecl; external libgtk4;
function gtk_widget_add_tick_callback(widget: PGtkWidget; callback: TGtkTickCallback; user_data: Tgpointer; notify: TGDestroyNotify): Tguint; cdecl; external libgtk4;
procedure gtk_widget_remove_tick_callback(widget: PGtkWidget; id: Tguint); cdecl; external libgtk4;
procedure gtk_widget_init_template(widget: PGtkWidget); cdecl; external libgtk4;
function gtk_widget_get_template_child(widget: PGtkWidget; widget_type: TGType; name: pchar): PGObject; cdecl; external libgtk4;
procedure gtk_widget_dispose_template(widget: PGtkWidget; widget_type: TGType); cdecl; external libgtk4;
procedure gtk_widget_class_set_template(widget_class: PGtkWidgetClass; template_bytes: PGBytes); cdecl; external libgtk4;
procedure gtk_widget_class_set_template_from_resource(widget_class: PGtkWidgetClass; resource_name: pchar); cdecl; external libgtk4;
procedure gtk_widget_class_bind_template_callback_full(widget_class: PGtkWidgetClass; callback_name: pchar; callback_symbol: TGCallback); cdecl; external libgtk4;
procedure gtk_widget_class_set_template_scope(widget_class: PGtkWidgetClass; scope: PGtkBuilderScope); cdecl; external libgtk4;
procedure gtk_widget_class_bind_template_child_full(widget_class: PGtkWidgetClass; name: pchar; internal_child: Tgboolean; struct_offset: Tgssize); cdecl; external libgtk4;
procedure gtk_widget_insert_action_group(widget: PGtkWidget; name: pchar; group: PGActionGroup); cdecl; external libgtk4;
function gtk_widget_activate_action(widget: PGtkWidget; name: pchar; format_string: pchar): Tgboolean; cdecl; varargs; external libgtk4;
function gtk_widget_activate_action_variant(widget: PGtkWidget; name: pchar; args: PGVariant): Tgboolean; cdecl; external libgtk4;
procedure gtk_widget_activate_default(widget: PGtkWidget); cdecl; external libgtk4;
procedure gtk_widget_set_font_map(widget: PGtkWidget; font_map: PPangoFontMap); cdecl; external libgtk4;
function gtk_widget_get_font_map(widget: PGtkWidget): PPangoFontMap; cdecl; external libgtk4;
function gtk_widget_get_first_child(widget: PGtkWidget): PGtkWidget; cdecl; external libgtk4;
function gtk_widget_get_last_child(widget: PGtkWidget): PGtkWidget; cdecl; external libgtk4;
function gtk_widget_get_next_sibling(widget: PGtkWidget): PGtkWidget; cdecl; external libgtk4;
function gtk_widget_get_prev_sibling(widget: PGtkWidget): PGtkWidget; cdecl; external libgtk4;
function gtk_widget_observe_children(widget: PGtkWidget): PGListModel; cdecl; external libgtk4;
function gtk_widget_observe_controllers(widget: PGtkWidget): PGListModel; cdecl; external libgtk4;
procedure gtk_widget_insert_after(widget: PGtkWidget; parent: PGtkWidget; previous_sibling: PGtkWidget); cdecl; external libgtk4;
procedure gtk_widget_insert_before(widget: PGtkWidget; parent: PGtkWidget; next_sibling: PGtkWidget); cdecl; external libgtk4;
procedure gtk_widget_set_focus_child(widget: PGtkWidget; child: PGtkWidget); cdecl; external libgtk4;
function gtk_widget_get_focus_child(widget: PGtkWidget): PGtkWidget; cdecl; external libgtk4;
procedure gtk_widget_snapshot_child(widget: PGtkWidget; child: PGtkWidget; snapshot: PGtkSnapshot); cdecl; external libgtk4;
function gtk_widget_should_layout(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;
function gtk_widget_get_css_name(self: PGtkWidget): pchar; cdecl; external libgtk4;
procedure gtk_widget_add_css_class(widget: PGtkWidget; css_class: pchar); cdecl; external libgtk4;
procedure gtk_widget_remove_css_class(widget: PGtkWidget; css_class: pchar); cdecl; external libgtk4;
function gtk_widget_has_css_class(widget: PGtkWidget; css_class: pchar): Tgboolean; cdecl; external libgtk4;
function gtk_widget_get_css_classes(widget: PGtkWidget): PPchar; cdecl; external libgtk4;
procedure gtk_widget_set_css_classes(widget: PGtkWidget; classes: PPchar); cdecl; external libgtk4;
procedure gtk_widget_get_color(widget: PGtkWidget; color: PGdkRGBA); cdecl; external libgtk4;
{$ENDIF read_function}

{$IFDEF read_struct}
type
  TGtkWidgetActionActivateFunc = procedure(widget: PGtkWidget; action_name: pchar; parameter: PGVariant); cdecl;
  {$ENDIF read_struct}

{$IFDEF read_function}
procedure gtk_widget_class_install_action(widget_class: PGtkWidgetClass; action_name: pchar; parameter_type: pchar; activate: TGtkWidgetActionActivateFunc); cdecl; external libgtk4;
procedure gtk_widget_class_install_property_action(widget_class: PGtkWidgetClass; action_name: pchar; property_name: pchar); cdecl; external libgtk4;
function gtk_widget_class_query_action(widget_class: PGtkWidgetClass; index_: Tguint; owner: PGType; action_name: PPchar; parameter_type: PPGVariantType;
  property_name: PPchar): Tgboolean; cdecl; external libgtk4;
procedure gtk_widget_action_set_enabled(widget: PGtkWidget; action_name: pchar; enabled: Tgboolean); cdecl; external libgtk4;
procedure gtk_widget_class_set_accessible_role(widget_class: PGtkWidgetClass; accessible_role: TGtkAccessibleRole); cdecl; external libgtk4;
function gtk_widget_class_get_accessible_role(widget_class: PGtkWidgetClass): TGtkAccessibleRole; cdecl; external libgtk4;
procedure gtk_widget_set_limit_events(widget: PGtkWidget; limit_events: Tgboolean); cdecl; external libgtk4;
function gtk_widget_get_limit_events(widget: PGtkWidget): Tgboolean; cdecl; external libgtk4;

function GTK_TYPE_REQUISITION: TGType;


// === Konventiert am: 6-7-26 14:18:13 ===

function GTK_TYPE_WIDGET: TGType;
function GTK_WIDGET(widget: Pointer): PGtkWidget;
function GTK_WIDGET_CLASS(klass: Pointer): PGtkWidgetClass;
function GTK_IS_WIDGET(widget: Pointer): Tgboolean;
function GTK_IS_WIDGET_CLASS(klass: Pointer): Tgboolean;
function GTK_WIDGET_GET_CLASS(obj: Pointer): PGtkWidgetClass;
{$ENDIF read_function}


{$IFDEF read_implementation}

function GTK_TYPE_WIDGET: TGType;
begin
  GTK_TYPE_WIDGET := gtk_widget_get_type;
end;

function GTK_WIDGET(widget: Pointer): PGtkWidget;
begin
  Result := PGtkWidget(g_type_check_instance_cast(widget, GTK_TYPE_WIDGET));
end;

function GTK_WIDGET_CLASS(klass: Pointer): PGtkWidgetClass;
begin
  Result := PGtkWidgetClass(g_type_check_class_cast(klass, GTK_TYPE_WIDGET));
end;

function GTK_IS_WIDGET(widget: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(widget, GTK_TYPE_WIDGET);
end;

function GTK_IS_WIDGET_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, GTK_TYPE_WIDGET);
end;

function GTK_WIDGET_GET_CLASS(obj: Pointer): PGtkWidgetClass;
begin
  Result := PGtkWidgetClass(PGTypeInstance(obj)^.g_class);
end;


function GTK_TYPE_REQUISITION: TGType;
begin
  GTK_TYPE_REQUISITION := gtk_requisition_get_type;
end;

{$ENDIF read_implementation}
