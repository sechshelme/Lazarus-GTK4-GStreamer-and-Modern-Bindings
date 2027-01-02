{$IFDEF read_interface}


const
  H5O_COPY_SHALLOW_HIERARCHY_FLAG = $0001;
  H5O_COPY_EXPAND_SOFT_LINK_FLAG = $0002;
  H5O_COPY_EXPAND_EXT_LINK_FLAG = $0004;
  H5O_COPY_EXPAND_REFERENCE_FLAG = $0008;
  H5O_COPY_WITHOUT_ATTR_FLAG = $0010;
  H5O_COPY_PRESERVE_NULL_FLAG = $0020;
  H5O_COPY_MERGE_COMMITTED_DTYPE_FLAG = $0040;
  H5O_COPY_ALL = $007F;
  H5O_SHMESG_NONE_FLAG = $0000;

const
  H5O_SHMESG_SDSPACE_FLAG = 1 shl $0001;
  H5O_SHMESG_DTYPE_FLAG = 1 shl $0003;
  H5O_SHMESG_FILL_FLAG = 1 shl $0005;
  H5O_SHMESG_PLINE_FLAG = 1 shl $000b;
  H5O_SHMESG_ATTR_FLAG = 1 shl $000c;

const
  H5O_SHMESG_ALL_FLAG = (((H5O_SHMESG_SDSPACE_FLAG or H5O_SHMESG_DTYPE_FLAG) or H5O_SHMESG_FILL_FLAG) or H5O_SHMESG_PLINE_FLAG) or H5O_SHMESG_ATTR_FLAG;
  H5O_HDR_CHUNK0_SIZE = $03;
  H5O_HDR_ATTR_CRT_ORDER_TRACKED = $04;
  H5O_HDR_ATTR_CRT_ORDER_INDEXED = $08;
  H5O_HDR_ATTR_STORE_PHASE_CHANGE = $10;
  H5O_HDR_STORE_TIMES = $20;
  H5O_HDR_ALL_FLAGS = (((H5O_HDR_CHUNK0_SIZE or H5O_HDR_ATTR_CRT_ORDER_TRACKED) or H5O_HDR_ATTR_CRT_ORDER_INDEXED) or H5O_HDR_ATTR_STORE_PHASE_CHANGE) or H5O_HDR_STORE_TIMES;
  H5O_SHMESG_MAX_NINDEXES = 8;
  H5O_SHMESG_MAX_LIST_SIZE = 5000;

const
  H5O_INFO_BASIC = $0001;
  H5O_INFO_TIME = $0002;
  H5O_INFO_NUM_ATTRS = $0004;
  H5O_INFO_ALL = H5O_INFO_BASIC or H5O_INFO_TIME or H5O_INFO_NUM_ATTRS;

  H5O_NATIVE_INFO_HDR = $0008;
  H5O_NATIVE_INFO_META_SIZE = $0010;
  H5O_NATIVE_INFO_ALL = H5O_NATIVE_INFO_HDR or H5O_NATIVE_INFO_META_SIZE;

type
  PH5O_type_t = ^TH5O_type_t;
  TH5O_type_t = LongInt;
const
  H5O_TYPE_UNKNOWN = -1;
  H5O_TYPE_GROUP = 0;
  H5O_TYPE_DATASET = 1;
  H5O_TYPE_NAMED_DATATYPE = 2;
  H5O_TYPE_MAP = 3;
  H5O_TYPE_NTYPES = 4;

type
  PH5O_hdr_info_t = ^TH5O_hdr_info_t;
  TH5O_hdr_info_t = record
    version: dword;
    nmesgs: dword;
    nchunks: dword;
    flags: dword;
    space: record
      total: Thsize_t;
      meta: Thsize_t;
      mesg: Thsize_t;
      free: Thsize_t;
      end;
    mesg: record
      present: Tuint64_t;
      shared: Tuint64_t;
      end;
  end;

type
  PH5O_info2_t = ^TH5O_info2_t;
  TH5O_info2_t = record
    fileno: QWord;
    token: TH5O_token_t;
    &type: TH5O_type_t;
    rc: DWord;
    atime: Int64;
    mtime: Int64;
    ctime: Int64;
    btime: Int64;
    num_attrs: Thsize_t;
  end;

  PH5O_native_info_t = ^TH5O_native_info_t;
  TH5O_native_info_t = record
    hdr: TH5O_hdr_info_t;
    meta_size: record
      obj: TH5_ih_info_t;
      attr: TH5_ih_info_t;
    end;
  end;

  PH5O_msg_crt_idx_t = ^TH5O_msg_crt_idx_t;
  TH5O_msg_crt_idx_t = Tuint32_t;

  TH5O_iterate2_t = function(obj: Thid_t; name: pchar; info: PH5O_info2_t; op_data: pointer): Therr_t; cdecl;

type
  PH5O_mcdt_search_ret_t = ^TH5O_mcdt_search_ret_t;
  TH5O_mcdt_search_ret_t = longint;
const
  H5O_MCDT_SEARCH_ERROR = -(1);
  H5O_MCDT_SEARCH_CONT = (-(1)) + 1;
  H5O_MCDT_SEARCH_STOP = (-(1)) + 2;

type
  TH5O_mcdt_search_cb_t = function(op_data: pointer): TH5O_mcdt_search_ret_t; cdecl;
  PH5O_mcdt_search_cb_t = ^TH5O_mcdt_search_cb_t;

function H5Oopen(loc_id: Thid_t; name: pchar; lapl_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Oopen_async(app_file: PChar; app_func: PChar; app_line: DWord;loc_id: Thid_t; name: PChar; lapl_id: Thid_t; es_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Oopen_by_token(loc_id: Thid_t; token: TH5O_token_t): Thid_t; cdecl; external libhdf5_serial;
function H5Oopen_by_idx(loc_id: Thid_t; group_name: pchar; idx_type: TH5_index_t; order: TH5_iter_order_t; n: Thsize_t;
  lapl_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Oopen_by_idx_async(app_file: PChar; app_func: PChar; app_line: DWord; loc_id: Thid_t; group_name: PChar; idx_type: TH5_index_t; order: TH5_iter_order_t;
  n: Thsize_t; lapl_id: Thid_t; es_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Oexists_by_name(loc_id: Thid_t; name: pchar; lapl_id: Thid_t): Thtri_t; cdecl; external libhdf5_serial;
function H5Oget_info3(loc_id: Thid_t; oinfo: PH5O_info2_t; fields: DWord): Therr_t; cdecl; external libhdf5_serial;
function H5Oget_info_by_name3(loc_id: Thid_t; name: PChar; oinfo: PH5O_info2_t;
  fields: DWord; lapl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oget_info_by_name_async(app_file: PChar; app_func: PChar; app_line: DWord;loc_id: Thid_t; name: PChar; oinfo: PH5O_info2_t;
  fields: DWord; lapl_id: Thid_t; es_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oget_info_by_idx3(loc_id: Thid_t; group_name: PChar; idx_type: TH5_index_t; order: TH5_iter_order_t; n: Thsize_t; oinfo: PH5O_info2_t; fields: DWord;
  lapl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oget_native_info(loc_id: Thid_t; oinfo: PH5O_native_info_t; fields: DWord): Therr_t; cdecl; external libhdf5_serial;
function H5Oget_native_info_by_name(loc_id: Thid_t; name: PChar; oinfo: PH5O_native_info_t;
  fields: DWord; lapl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oget_native_info_by_idx(loc_id: Thid_t; group_name: PChar; idx_type: TH5_index_t; order: TH5_iter_order_t; n: Thsize_t; oinfo: PH5O_native_info_t;
  fields: DWord; lapl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Olink(obj_id: Thid_t; new_loc_id: Thid_t; new_name: pchar; lcpl_id: Thid_t; lapl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oincr_refcount(object_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Odecr_refcount(object_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Ocopy(src_loc_id: Thid_t; src_name: pchar; dst_loc_id: Thid_t; dst_name: pchar; ocpypl_id: Thid_t;
  lcpl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Ocopy_async(app_file: PChar; app_func: PChar; app_line: DWord; src_loc_id: Thid_t; src_name: PChar; dst_loc_id: Thid_t;
  dst_name: PChar; ocpypl_id: Thid_t; lcpl_id: Thid_t; es_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oset_comment(obj_id: Thid_t; comment: pchar): Therr_t; cdecl; external libhdf5_serial;
function H5Oset_comment_by_name(loc_id: Thid_t; name: pchar; comment: pchar; lapl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oget_comment(obj_id: Thid_t; comment: pchar; bufsize: Tsize_t): Tssize_t; cdecl; external libhdf5_serial;
function H5Oget_comment_by_name(loc_id: Thid_t; name: pchar; comment: pchar; bufsize: Tsize_t; lapl_id: Thid_t): Tssize_t; cdecl; external libhdf5_serial;
function H5Ovisit3(obj_id: Thid_t; idx_type: TH5_index_t; order: TH5_iter_order_t;
  op: TH5O_iterate2_t; op_data: Pointer; fields: DWord): Therr_t; cdecl; external libhdf5_serial;
function H5Ovisit_by_name3(loc_id: Thid_t; obj_name: PChar; idx_type: TH5_index_t; order: TH5_iter_order_t; op: TH5O_iterate2_t; op_data: Pointer; fields: DWord;
  lapl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oclose(object_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oclose_async(app_file: PChar; app_func: PChar; app_line: DWord;
  object_id: Thid_t; es_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oflush(obj_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oflush_async(app_file: PChar; app_func: PChar; app_line: DWord;
  obj_id: Thid_t; es_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Orefresh_async(app_file: PChar; app_func: PChar; app_line: DWord;
  oid: Thid_t; es_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Orefresh(oid: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Odisable_mdc_flushes(object_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oenable_mdc_flushes(object_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oare_mdc_flushes_disabled(object_id: Thid_t; are_disabled: Phbool_t): Therr_t; cdecl; external libhdf5_serial;

var
  H5O_TOKEN_UNDEF_g: TH5O_token_t; cvar; external libhdf5_serial;

type
  PH5O_stat_t = ^TH5O_stat_t;
  TH5O_stat_t = record
    size: Thsize_t;
    free: Thsize_t;
    nmesgs: DWord;
    nchunks: DWord;
  end;

  PH5O_info1_t = ^TH5O_info1_t;
  TH5O_info1_t = record
    fileno: QWord;
    addr: Thaddr_t;
    &type: TH5O_type_t;
    rc: DWord;
    atime: Int64;
    mtime: Int64;
    ctime: Int64;
    btime: Int64;
    num_attrs: Thsize_t;
    hdr: TH5O_hdr_info_t;
    meta_size: record
      obj: TH5_ih_info_t;
      attr: TH5_ih_info_t;
    end;
  end;

  TH5O_iterate1_t = function(obj: Thid_t; name: PChar; info: PH5O_info1_t;
    op_data: Pointer): Therr_t; cdecl;

function H5Oopen_by_addr(loc_id: Thid_t; addr: Thaddr_t): Thid_t; cdecl; external libhdf5_serial;
function H5Oget_info1(loc_id: Thid_t; oinfo: PH5O_info1_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oget_info_by_name1(loc_id: Thid_t; name: PChar; oinfo: PH5O_info1_t;
  lapl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oget_info_by_idx1(loc_id: Thid_t; group_name: PChar; idx_type: TH5_index_t;order: TH5_iter_order_t; n: Thsize_t; oinfo: PH5O_info1_t;
  lapl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oget_info2(loc_id: Thid_t; oinfo: PH5O_info1_t; fields: DWord): Therr_t; cdecl; external libhdf5_serial;
function H5Oget_info_by_name2(loc_id: Thid_t; name: PChar; oinfo: PH5O_info1_t;
  fields: DWord; lapl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Oget_info_by_idx2(loc_id: Thid_t; group_name: PChar; idx_type: TH5_index_t; order: TH5_iter_order_t; n: Thsize_t; oinfo: PH5O_info1_t; fields: DWord;
  lapl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Ovisit1(obj_id: Thid_t; idx_type: TH5_index_t; order: TH5_iter_order_t; op: TH5O_iterate1_t; op_data: Pointer): Therr_t; cdecl; external libhdf5_serial;
function H5Ovisit_by_name1(loc_id: Thid_t; obj_name: PChar; idx_type: TH5_index_t; order: TH5_iter_order_t; op: TH5O_iterate1_t; op_data: Pointer;
  lapl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Ovisit2(obj_id: Thid_t; idx_type: TH5_index_t; order: TH5_iter_order_t;
  op: TH5O_iterate1_t; op_data: Pointer; fields: DWord): Therr_t; cdecl; external libhdf5_serial;
function H5Ovisit_by_name2(loc_id: Thid_t; obj_name: PChar; idx_type: TH5_index_t; order: TH5_iter_order_t; op: TH5O_iterate1_t; op_data: Pointer; fields: DWord;
  lapl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;

  // === Konventiert am: 21-8-26 14:23:49 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}

{$ENDIF read_implementation}
