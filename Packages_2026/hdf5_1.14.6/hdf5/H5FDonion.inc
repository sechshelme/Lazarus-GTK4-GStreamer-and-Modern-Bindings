{$IFDEF read_interface}

const
//  H5FD_ONION_VALUE = H5_VFD_ONION;
  H5FD_ONION_FAPL_INFO_VERSION_CURR = 1;
  H5FD_ONION_FAPL_INFO_CREATE_FLAG_ENABLE_PAGE_ALIGNMENT = $0001;
  H5FD_ONION_FAPL_INFO_COMMENT_MAX_LEN = 255;
  H5FD_ONION_FAPL_INFO_REVISION_ID_LATEST = High(QWord);

type
  PH5FD_onion_target_file_constant_t = ^TH5FD_onion_target_file_constant_t;
  TH5FD_onion_target_file_constant_t = LongInt;

const
  H5FD_ONION_STORE_TARGET_ONION = 0;

type
  PH5FD_onion_fapl_info_t = ^TH5FD_onion_fapl_info_t;
  TH5FD_onion_fapl_info_t = record
    version: Byte;
    backing_fapl_id: Thid_t;
    page_size: DWord;
    store_target: TH5FD_onion_target_file_constant_t;
    revision_num: QWord;
    force_write_open: Byte;
    creation_flags: Byte;
    comment: array[0..H5FD_ONION_FAPL_INFO_COMMENT_MAX_LEN] of Char;
  end;

function H5FD_onion_init: Thid_t; cdecl; external libhdf5_serial;
function H5Pget_fapl_onion(fapl_id: Thid_t; fa_out: PH5FD_onion_fapl_info_t): Therr_t; cdecl; external libhdf5_serial;
function H5Pset_fapl_onion(fapl_id: Thid_t; fa: PH5FD_onion_fapl_info_t): Therr_t; cdecl; external libhdf5_serial;
function H5FDonion_get_revision_count(filename: PChar; fapl_id: Thid_t; revision_count: PQWord): Therr_t; cdecl; external libhdf5_serial;

function H5FD_ONION: Thid_t;

{$ENDIF read_interface}

{$IFDEF read_implementation}

function H5FD_ONION: Thid_t;
begin
  Result := H5FDperform_init(@H5FD_onion_init);
end;

{$ENDIF read_implementation}
