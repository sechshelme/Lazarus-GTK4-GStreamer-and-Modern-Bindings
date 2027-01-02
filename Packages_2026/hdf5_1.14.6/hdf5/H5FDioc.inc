{$IFDEF read_interface}

const
  H5FD_IOC_NAME = 'ioc';

{$ifdef H5_HAVE_IOC_VFD}
const
  H5FD_IOC_CURR_FAPL_VERSION = 1;
  H5FD_IOC_FAPL_MAGIC = $FED21331;
  H5FD_IOC_DEFAULT_THREAD_POOL_SIZE = 4;
  H5FD_IOC_THREAD_POOL_SIZE = 'H5FD_IOC_THREAD_POOL_SIZE';

type
  PH5FD_ioc_config_t = ^TH5FD_ioc_config_t;
  TH5FD_ioc_config_t = record
    magic: DWord;
    version: DWord;
    thread_pool_size: LongInt;
  end;

function H5FD_ioc_init: Thid_t; cdecl; external libhdf5_serial;
function H5Pset_fapl_ioc(fapl_id: Thid_t; vfd_config: PH5FD_ioc_config_t): Therr_t; cdecl; external libhdf5_serial;
function H5Pget_fapl_ioc(fapl_id: Thid_t; config_out: PH5FD_ioc_config_t): Therr_t; cdecl; external libhdf5_serial;
procedure H5FD_ioc_begin_thread_exclusive; cdecl; external libhdf5_serial;
procedure H5FD_ioc_end_thread_exclusive; cdecl; external libhdf5_serial;
{$endif}

function H5FD_IOC: Thid_t;

{$ENDIF read_interface}

{$IFDEF read_implementation}

function H5FD_IOC: Thid_t;
begin
  {$ifdef H5_HAVE_IOC_VFD}
  Result := H5FDperform_init(@H5FD_ioc_init);
  {$else}
  Result := H5I_INVALID_HID;
  {$endif}
end;

{$ENDIF read_implementation}
