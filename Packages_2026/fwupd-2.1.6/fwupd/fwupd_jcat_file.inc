{$IFDEF read_struct}
type
  TFwupdJcatFile = record
    parent_instance: TGObject;
  end;
  PFwupdJcatFile = ^TFwupdJcatFile;

  TFwupdJcatFileClass = record
    parent_class: TGObjectClass;
  end;
  PFwupdJcatFileClass = ^TFwupdJcatFileClass;
{$ENDIF read_struct}

{$IFDEF read_function}
function fwupd_jcat_file_get_type: TGType; cdecl; external libfwupd;
function fwupd_jcat_file_new: PFwupdJcatFile; cdecl; external libfwupd;
function fwupd_jcat_file_import_stream(self: PFwupdJcatFile; istream: PGInputStream; error: PPGError): Tgboolean; cdecl; external libfwupd;
function fwupd_jcat_file_import_bytes(self: PFwupdJcatFile; blob: PGBytes; error: PPGError): Tgboolean; cdecl; external libfwupd;
function fwupd_jcat_file_import_json(self: PFwupdJcatFile; json: Pgchar; error: PPGError): Tgboolean; cdecl; external libfwupd;
function fwupd_jcat_file_export_bytes(self: PFwupdJcatFile; error: PPGError): PGBytes; cdecl; external libfwupd;
function fwupd_jcat_file_export_json(self: PFwupdJcatFile; flags: TFwupdCodecFlags; error: PPGError): Pgchar; cdecl; external libfwupd;
function fwupd_jcat_file_get_items(self: PFwupdJcatFile): PGPtrArray; cdecl; external libfwupd;
function fwupd_jcat_file_get_item_by_id(self: PFwupdJcatFile; id: Pgchar; error: PPGError): PFwupdJcatItem; cdecl; external libfwupd;
function fwupd_jcat_file_get_item_default(self: PFwupdJcatFile; error: PPGError): PFwupdJcatItem; cdecl; external libfwupd;
procedure fwupd_jcat_file_add_item(self: PFwupdJcatFile; item: PFwupdJcatItem); cdecl; external libfwupd;
function fwupd_jcat_file_get_version_major(self: PFwupdJcatFile): Tguint32; cdecl; external libfwupd;
function fwupd_jcat_file_get_version_minor(self: PFwupdJcatFile): Tguint32; cdecl; external libfwupd;

function FWUPD_TYPE_JCAT_FILE: TGType;
function FWUPD_JCAT_FILE(obj: Pointer): PFwupdJcatFile;
function FWUPD_IS_JCAT_FILE(obj: Pointer): Tgboolean;
{$ENDIF read_function}

{$IFDEF read_implementation}
function FWUPD_TYPE_JCAT_FILE: TGType;
begin
  Result := fwupd_jcat_file_get_type;
end;

function FWUPD_JCAT_FILE(obj: Pointer): PFwupdJcatFile;
begin
  Result := PFwupdJcatFile(g_type_check_instance_cast(obj, FWUPD_TYPE_JCAT_FILE));
end;

function FWUPD_IS_JCAT_FILE(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, FWUPD_TYPE_JCAT_FILE);
end;
{$ENDIF read_implementation}
