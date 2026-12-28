

{$IFDEF read_struct}
type
  TFwupdJcatBlob = record
    parent_instance: TGObject;
  end;
  PFwupdJcatBlob = ^TFwupdJcatBlob;

  TFwupdJcatBlobClass = record
    parent_class: TGObjectClass;
  end;
  PFwupdJcatBlobClass = ^TFwupdJcatBlobClass;
{$ENDIF read_struct}

{$IFDEF read_function}
function fwupd_jcat_blob_get_type: TGType; cdecl; external libfwupd;
function fwupd_jcat_blob_new(kind: TFwupdJcatBlobKind; data: PGBytes; flags: TFwupdJcatBlobFlags): PFwupdJcatBlob; cdecl; external libfwupd;
function fwupd_jcat_blob_new_utf8(kind: TFwupdJcatBlobKind; data: Pgchar): PFwupdJcatBlob; cdecl; external libfwupd;
function fwupd_jcat_blob_get_data(self: PFwupdJcatBlob): PGBytes; cdecl; external libfwupd;
function fwupd_jcat_blob_get_data_as_string(self: PFwupdJcatBlob): Pgchar; cdecl; external libfwupd;
function fwupd_jcat_blob_get_kind(self: PFwupdJcatBlob): TFwupdJcatBlobKind; cdecl; external libfwupd;
function fwupd_jcat_blob_get_target(self: PFwupdJcatBlob): TFwupdJcatBlobKind; cdecl; external libfwupd;
procedure fwupd_jcat_blob_set_target(self: PFwupdJcatBlob; target: TFwupdJcatBlobKind); cdecl; external libfwupd;
function fwupd_jcat_blob_get_timestamp(self: PFwupdJcatBlob): Tguint64; cdecl; external libfwupd;
procedure fwupd_jcat_blob_set_timestamp(self: PFwupdJcatBlob; timestamp: Tguint64); cdecl; external libfwupd;

function FWUPD_TYPE_JCAT_BLOB: TGType;
function FWUPD_JCAT_BLOB(obj: Pointer): PFwupdJcatBlob;
function FWUPD_IS_JCAT_BLOB(obj: Pointer): Tgboolean;
{$ENDIF read_function}

{$IFDEF read_implementation}
function FWUPD_TYPE_JCAT_BLOB: TGType;
begin
  Result := fwupd_jcat_blob_get_type;
end;

function FWUPD_JCAT_BLOB(obj: Pointer): PFwupdJcatBlob;
begin
  Result := PFwupdJcatBlob(g_type_check_instance_cast(obj, FWUPD_TYPE_JCAT_BLOB));
end;

function FWUPD_IS_JCAT_BLOB(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, FWUPD_TYPE_JCAT_BLOB);
end;
{$ENDIF read_implementation}
