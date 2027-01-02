{$IFDEF read_interface}

const
  H5ES_NONE = 0;
  H5ES_WAIT_FOREVER = High(QWord);
  H5ES_WAIT_NONE = 0;

type
  PH5ES_status_t = ^TH5ES_status_t;
  TH5ES_status_t = LongInt;

const
  H5ES_STATUS_IN_PROGRESS = 0;
  H5ES_STATUS_SUCCEED = 1;
  H5ES_STATUS_CANCELED = 2;
  H5ES_STATUS_FAIL = 3;

type
  PH5ES_op_info_t = ^TH5ES_op_info_t;
  TH5ES_op_info_t = record
    api_name: PChar;
    api_args: PChar;
    app_file_name: PChar;
    app_func_name: PChar;
    app_line_num: DWord;
    op_ins_count: QWord;
    op_ins_ts: QWord;
    op_exec_ts: QWord;
    op_exec_time: QWord;
  end;

  PH5ES_err_info_t = ^TH5ES_err_info_t;
  TH5ES_err_info_t = record
    api_name: PChar;
    api_args: PChar;
    app_file_name: PChar;
    app_func_name: PChar;
    app_line_num: DWord;
    op_ins_count: QWord;
    op_ins_ts: QWord;
    op_exec_ts: QWord;
    op_exec_time: QWord;
    err_stack_id: Thid_t;
  end;

  TH5ES_event_insert_func_t = function(op_info: PH5ES_op_info_t; ctx: Pointer): LongInt; cdecl;
  TH5ES_event_complete_func_t = function(op_info: PH5ES_op_info_t; status: TH5ES_status_t; err_stack: Thid_t; ctx: Pointer): LongInt; cdecl;

function H5EScreate: Thid_t; cdecl; external libhdf5_serial;
function H5ESwait(es_id: Thid_t; timeout: QWord; num_in_progress: Psize_t; err_occurred: Phbool_t): Therr_t; cdecl; external libhdf5_serial;
function H5EScancel(es_id: Thid_t; num_not_canceled: Psize_t; err_occurred: Phbool_t): Therr_t; cdecl; external libhdf5_serial;
function H5ESget_count(es_id: Thid_t; count: Psize_t): Therr_t; cdecl; external libhdf5_serial;
function H5ESget_op_counter(es_id: Thid_t; counter: PQWord): Therr_t; cdecl; external libhdf5_serial;
function H5ESget_err_status(es_id: Thid_t; err_occurred: Phbool_t): Therr_t; cdecl; external libhdf5_serial;
function H5ESget_err_count(es_id: Thid_t; num_errs: Psize_t): Therr_t; cdecl; external libhdf5_serial;
function H5ESget_err_info(es_id: Thid_t; num_err_info: Tsize_t; err_info: PH5ES_err_info_t; err_cleared: Psize_t): Therr_t; cdecl; external libhdf5_serial;
function H5ESfree_err_info(num_err_info: Tsize_t; err_info: PH5ES_err_info_t): Therr_t; cdecl; external libhdf5_serial;
function H5ESregister_insert_func(es_id: Thid_t; func: TH5ES_event_insert_func_t; ctx: Pointer): Therr_t; cdecl; external libhdf5_serial;
function H5ESregister_complete_func(es_id: Thid_t; func: TH5ES_event_complete_func_t; ctx: Pointer): Therr_t; cdecl; external libhdf5_serial;
function H5ESclose(es_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;

{$ENDIF read_interface}

{$IFDEF read_implementation}

{$ENDIF read_implementation}
