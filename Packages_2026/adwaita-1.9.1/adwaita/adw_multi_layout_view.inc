{$IFDEF read_interface}

type
  PAdwMultiLayoutView = ^TAdwMultiLayoutView;
  TAdwMultiLayoutView = record
    parent_instance: TGtkWidget;
  end;

  PAdwMultiLayoutViewClass = ^TAdwMultiLayoutViewClass;
  TAdwMultiLayoutViewClass = record
    parent_class: TGtkWidgetClass;
  end;

function adw_multi_layout_view_get_type: TGType; cdecl; external libadwaita;
function adw_multi_layout_view_new: PGtkWidget; cdecl; external libadwaita;
function adw_multi_layout_view_get_layout(self: PAdwMultiLayoutView): PAdwLayout; cdecl; external libadwaita;
procedure adw_multi_layout_view_set_layout(self: PAdwMultiLayoutView; layout: PAdwLayout); cdecl; external libadwaita;
function adw_multi_layout_view_get_layout_name(self: PAdwMultiLayoutView): Pchar; cdecl; external libadwaita;
procedure adw_multi_layout_view_set_layout_name(self: PAdwMultiLayoutView; name: Pchar); cdecl; external libadwaita;
procedure adw_multi_layout_view_add_layout(self: PAdwMultiLayoutView; layout: PAdwLayout); cdecl; external libadwaita;
procedure adw_multi_layout_view_remove_layout(self: PAdwMultiLayoutView; layout: PAdwLayout); cdecl; external libadwaita;
function adw_multi_layout_view_get_layout_by_name(self: PAdwMultiLayoutView; name: Pchar): PAdwLayout; cdecl; external libadwaita;
function adw_multi_layout_view_get_child(self: PAdwMultiLayoutView; id: Pchar): PGtkWidget; cdecl; external libadwaita;
procedure adw_multi_layout_view_set_child(self: PAdwMultiLayoutView; id: Pchar; child: PGtkWidget); cdecl; external libadwaita;

// === Konventiert am: 1-1-27 15:59:00 ===

function ADW_TYPE_MULTI_LAYOUT_VIEW: TGType;
function ADW_MULTI_LAYOUT_VIEW(obj: Pointer): PAdwMultiLayoutView;
function ADW_MULTI_LAYOUT_VIEW_CLASS(klass: Pointer): PAdwMultiLayoutViewClass;
function ADW_IS_MULTI_LAYOUT_VIEW(obj: Pointer): Tgboolean;
function ADW_IS_MULTI_LAYOUT_VIEW_CLASS(klass: Pointer): Tgboolean;
function ADW_MULTI_LAYOUT_VIEW_GET_CLASS(obj: Pointer): PAdwMultiLayoutViewClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_MULTI_LAYOUT_VIEW: TGType;
begin
  ADW_TYPE_MULTI_LAYOUT_VIEW := adw_multi_layout_view_get_type;
end;

function ADW_MULTI_LAYOUT_VIEW(obj: Pointer): PAdwMultiLayoutView;
begin
  Result := PAdwMultiLayoutView(g_type_check_instance_cast(obj, ADW_TYPE_MULTI_LAYOUT_VIEW));
end;

function ADW_MULTI_LAYOUT_VIEW_CLASS(klass: Pointer): PAdwMultiLayoutViewClass;
begin
  Result := PAdwMultiLayoutViewClass(g_type_check_class_cast(klass, ADW_TYPE_MULTI_LAYOUT_VIEW));
end;

function ADW_IS_MULTI_LAYOUT_VIEW(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_MULTI_LAYOUT_VIEW);
end;

function ADW_IS_MULTI_LAYOUT_VIEW_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_MULTI_LAYOUT_VIEW);
end;

function ADW_MULTI_LAYOUT_VIEW_GET_CLASS(obj: Pointer): PAdwMultiLayoutViewClass;
begin
  Result := PAdwMultiLayoutViewClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
