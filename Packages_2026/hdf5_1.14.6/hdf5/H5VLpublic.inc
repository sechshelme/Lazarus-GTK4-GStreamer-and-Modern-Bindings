{$IFDEF read_interface}

const
  H5VL_VERSION = 3;

  H5_VOL_INVALID = -1;
  H5_VOL_NATIVE = 0;
  H5_VOL_RESERVED = 256;
  H5_VOL_MAX = 65535;

  // Capability flags for VOL connectors
  H5VL_CAP_FLAG_NONE = $0000000000000000;
  H5VL_CAP_FLAG_THREADSAFE = $0000000000000001;
  H5VL_CAP_FLAG_ASYNC = $0000000000000002;
  H5VL_CAP_FLAG_NATIVE_FILES = $0000000000000004;
  H5VL_CAP_FLAG_ATTR_BASIC = $0000000000000008;
  H5VL_CAP_FLAG_ATTR_MORE = $0000000000000010;
  H5VL_CAP_FLAG_DATASET_BASIC = $0000000000000020;
  H5VL_CAP_FLAG_DATASET_MORE = $0000000000000040;
  H5VL_CAP_FLAG_FILE_BASIC = $0000000000000080;
  H5VL_CAP_FLAG_FILE_MORE = $0000000000000100;
  H5VL_CAP_FLAG_GROUP_BASIC = $0000000000000200;
  H5VL_CAP_FLAG_GROUP_MORE = $0000000000000400;
  H5VL_CAP_FLAG_LINK_BASIC = $0000000000000800;
  H5VL_CAP_FLAG_LINK_MORE = $0000000000001000;
  H5VL_CAP_FLAG_MAP_BASIC = $0000000000002000;
  H5VL_CAP_FLAG_MAP_MORE = $0000000000004000;
  H5VL_CAP_FLAG_OBJECT_BASIC = $0000000000008000;
  H5VL_CAP_FLAG_OBJECT_MORE = $0000000000010000;
  H5VL_CAP_FLAG_REF_BASIC = $0000000000020000;
  H5VL_CAP_FLAG_REF_MORE = $0000000000040000;
  H5VL_CAP_FLAG_OBJ_REF = $0000000000080000;
  H5VL_CAP_FLAG_REG_REF = $0000000000100000;
  H5VL_CAP_FLAG_ATTR_REF = $0000000000200000;
  H5VL_CAP_FLAG_STORED_DATATYPES = $0000000000400000;
  H5VL_CAP_FLAG_CREATION_ORDER = $0000000000800000;
  H5VL_CAP_FLAG_ITERATE = $0000000001000000;
  H5VL_CAP_FLAG_STORAGE_SIZE = $0000000002000000;
  H5VL_CAP_FLAG_BY_IDX = $0000000004000000;
  H5VL_CAP_FLAG_GET_PLIST = $0000000008000000;
  H5VL_CAP_FLAG_FLUSH_REFRESH = $0000000010000000;
  H5VL_CAP_FLAG_EXTERNAL_LINKS = $0000000020000000;
  H5VL_CAP_FLAG_HARD_LINKS = $0000000040000000;
  H5VL_CAP_FLAG_SOFT_LINKS = $0000000080000000;
  H5VL_CAP_FLAG_UD_LINKS = $0000000100000000;
  H5VL_CAP_FLAG_TRACK_TIMES = $0000000200000000;
  H5VL_CAP_FLAG_MOUNT = $0000000400000000;
  H5VL_CAP_FLAG_FILTERS = $0000000800000000;
  H5VL_CAP_FLAG_FILL_VALUES = $0000001000000000;

  // Flags to return from H5VLquery_optional API and 'opt_query' callbacks
  H5VL_OPT_QUERY_SUPPORTED = $0001;
  H5VL_OPT_QUERY_READ_DATA = $0002;
  H5VL_OPT_QUERY_WRITE_DATA = $0004;
  H5VL_OPT_QUERY_QUERY_METADATA = $0008;
  H5VL_OPT_QUERY_MODIFY_METADATA = $0010;
  H5VL_OPT_QUERY_COLLECTIVE = $0020;
  H5VL_OPT_QUERY_NO_ASYNC = $0040;
  H5VL_OPT_QUERY_MULTI_OBJ = $0080;

type
  PH5VL_class_value_t = ^TH5VL_class_value_t;
  TH5VL_class_value_t = LongInt;

  PH5VL_subclass_t = ^TH5VL_subclass_t;
  TH5VL_subclass_t = LongInt;

const
  H5VL_SUBCLS_NONE = 0;
  H5VL_SUBCLS_INFO = 1;
  H5VL_SUBCLS_WRAP = 2;
  H5VL_SUBCLS_ATTR = 3;
  H5VL_SUBCLS_DATASET = 4;
  H5VL_SUBCLS_DATATYPE = 5;
  H5VL_SUBCLS_FILE = 6;
  H5VL_SUBCLS_GROUP = 7;
  H5VL_SUBCLS_LINK = 8;
  H5VL_SUBCLS_OBJECT = 9;
  H5VL_SUBCLS_REQUEST = 10;
  H5VL_SUBCLS_BLOB = 11;
  H5VL_SUBCLS_TOKEN = 12;

function H5VLregister_connector_by_name(connector_name: PChar; vipl_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5VLregister_connector_by_value(connector_value: TH5VL_class_value_t; vipl_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5VLis_connector_registered_by_name(name: PChar): Thtri_t; cdecl; external libhdf5_serial;
function H5VLis_connector_registered_by_value(connector_value: TH5VL_class_value_t): Thtri_t; cdecl; external libhdf5_serial;
function H5VLget_connector_id(obj_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5VLget_connector_id_by_name(name: PChar): Thid_t; cdecl; external libhdf5_serial;
function H5VLget_connector_id_by_value(connector_value: TH5VL_class_value_t): Thid_t; cdecl; external libhdf5_serial;
function H5VLget_connector_name(id: Thid_t; name: PChar; size: Tsize_t): Tssize_t; cdecl; external libhdf5_serial;
function H5VLclose(connector_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLunregister_connector(connector_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLquery_optional(obj_id: Thid_t; subcls: TH5VL_subclass_t; opt_type: LongInt; flags: PQWord): Therr_t; cdecl; external libhdf5_serial;
function H5VLobject_is_native(obj_id: Thid_t; is_native: Phbool_t): Therr_t; cdecl; external libhdf5_serial;

{$ENDIF read_interface}

{$IFDEF read_implementation}

{$ENDIF read_implementation}
