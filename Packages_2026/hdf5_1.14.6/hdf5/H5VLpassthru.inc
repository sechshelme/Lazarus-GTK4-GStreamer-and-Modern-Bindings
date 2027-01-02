{$IFDEF read_interface}

const
  H5VL_PASSTHRU_NAME = 'pass_through';
  H5VL_PASSTHRU_VALUE = 1;
  H5VL_PASSTHRU_VERSION = 0;

type
  PH5VL_pass_through_info_t = ^TH5VL_pass_through_info_t;
  TH5VL_pass_through_info_t = record
    under_vol_id: Thid_t;
    under_vol_info: Pointer;
  end;

function H5VL_pass_through_register: Thid_t; cdecl; external libhdf5_serial;

function H5VL_PASSTHRU: Thid_t; inline;

{$ENDIF read_interface}

{$IFDEF read_implementation}

function H5VL_PASSTHRU: Thid_t;
begin
  Result := H5VL_pass_through_register;
end;

{$ENDIF read_implementation}
