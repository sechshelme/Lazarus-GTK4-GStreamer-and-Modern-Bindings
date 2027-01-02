{$IFDEF read_interface}

type
  TH5I_future_realize_func_t = function(future_object: Pointer; actual_object_id: Phid_t): Therr_t; cdecl;
  TH5I_future_discard_func_t = function(future_object: Pointer): Therr_t; cdecl;

function H5Iregister_future(&type: TH5I_type_t; &object: Pointer;
  realize_cb: TH5I_future_realize_func_t; discard_cb: TH5I_future_discard_func_t): Thid_t; cdecl; external libhdf5_serial;

{$ENDIF read_interface}

{$IFDEF read_implementation}

{$ENDIF read_implementation}
