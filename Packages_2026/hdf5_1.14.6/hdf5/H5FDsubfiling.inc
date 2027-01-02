{$IFDEF read_interface}

const
  H5FD_SUBFILING_NAME = 'subfiling';

{$ifdef H5_HAVE_SUBFILING_VFD}
const
  H5FD_SUBFILING_CURR_FAPL_VERSION = 1;
  H5FD_SUBFILING_FAPL_MAGIC = $FED01331;
  H5FD_SUBFILING_DEFAULT_STRIPE_SIZE = 32 * 1024 * 1024;
  H5FD_SUBFILING_DEFAULT_STRIPE_COUNT = -1;

  H5FD_SUBFILING_STRIPE_SIZE = 'H5FD_SUBFILING_STRIPE_SIZE';
  H5FD_SUBFILING_IOC_PER_NODE = 'H5FD_SUBFILING_IOC_PER_NODE';
  H5FD_SUBFILING_IOC_SELECTION_CRITERIA = 'H5FD_SUBFILING_IOC_SELECTION_CRITERIA';
  H5FD_SUBFILING_SUBFILE_PREFIX = 'H5FD_SUBFILING_SUBFILE_PREFIX';
  H5FD_SUBFILING_CONFIG_FILE_PREFIX = 'H5FD_SUBFILING_CONFIG_FILE_PREFIX';

type
  PH5FD_subfiling_ioc_select_t = ^TH5FD_subfiling_ioc_select_t;
  TH5FD_subfiling_ioc_select_t = LongInt;

const
  SELECT_IOC_ONE_PER_NODE = 0;
  SELECT_IOC_EVERY_NTH_RANK = 1;
  SELECT_IOC_WITH_CONFIG = 2;
  SELECT_IOC_TOTAL = 3;
  ioc_selection_options = 4;

type
  PH5FD_subfiling_params_t = ^TH5FD_subfiling_params_t;
  TH5FD_subfiling_params_t = record
    ioc_selection: TH5FD_subfiling_ioc_select_t;
    stripe_size: Int64;
    stripe_count: Int32;
  end;

  PH5FD_subfiling_config_t = ^TH5FD_subfiling_config_t;
  TH5FD_subfiling_config_t = record
    magic: DWord;
    version: DWord;
    ioc_fapl_id: Thid_t;
    require_ioc: Boolean;
    shared_cfg: TH5FD_subfiling_params_t;
  end;

function H5FD_subfiling_init: Thid_t; cdecl; external libhdf5_serial;
function H5Pset_fapl_subfiling(fapl_id: Thid_t; vfd_config: PH5FD_subfiling_config_t): Therr_t; cdecl; external libhdf5_serial;
function H5Pget_fapl_subfiling(fapl_id: Thid_t; config_out: PH5FD_subfiling_config_t): Therr_t; cdecl; external libhdf5_serial;
{$endif}

function H5FD_SUBFILING: Thid_t; inline;

{$ENDIF read_interface}

{$IFDEF read_implementation}

function H5FD_SUBFILING: Thid_t;
begin
  {$ifdef H5_HAVE_SUBFILING_VFD}
  Result := H5FDperform_init(@H5FD_subfiling_init);
  {$else}
  Result := H5I_INVALID_HID;
  {$endif}
end;

{$ENDIF read_implementation}
