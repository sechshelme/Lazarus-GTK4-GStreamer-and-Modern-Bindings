{$IFDEF read_interface}

function H5ESinsert_request(es_id: Thid_t; connector_id: Thid_t; request: Pointer): Therr_t; cdecl; external libhdf5_serial;
function H5ESget_requests(es_id: Thid_t; order: TH5_iter_order_t; connector_ids: Phid_t; requests: PPointer; array_len: Tsize_t; count: Psize_t): Therr_t; cdecl; external libhdf5_serial;

{$ENDIF read_interface}

{$IFDEF read_implementation}

{$ENDIF read_implementation}
