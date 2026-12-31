{$IFDEF read_interface}

type
  Pgsl_sf_alf_t = ^Tgsl_sf_alf_t;
  Tgsl_sf_alf_t = longint;

const
  GSL_SF_ALF_SCHMIDT = 0;
  GSL_SF_ALF_SPHARM  = 1;
  GSL_SF_ALF_FULL    = 2;
  GSL_SF_ALF_FOURPI  = 3;
  GSL_SF_ALF_NONE    = 4;

  GSL_SF_ALF_FLG_CSPHASE = 1 shl 0;

function gsl_sf_alf_precompute(norm: Tgsl_sf_alf_t; lmax: Tsize_t; mmax: Tsize_t; flags: Tsize_t;
  output_array: Pdouble): longint; cdecl; external libgsl;
function gsl_sf_alf_array_size(lmax: Tsize_t; mmax: Tsize_t): Tsize_t; cdecl; external libgsl;
function gsl_sf_alf_array(lmax: Tsize_t; mmax: Tsize_t; x: double; result_array: Pdouble): longint; cdecl; external libgsl;
function gsl_sf_alf_deriv_array(lmax: Tsize_t; mmax: Tsize_t; x: double;
  result_array: Pdouble; result_deriv_array: Pdouble): longint; cdecl; external libgsl;
function gsl_sf_alf_vsh_array(lmax: Tsize_t; mmax: Tsize_t; x: double;
  result_array: Pdouble; result_deriv_array: Pdouble): longint; cdecl; external libgsl;

function gsl_sf_alf_nlm(lmax: Tsize_t; mmax: Tsize_t): Tsize_t; cdecl; external libgsl;
function gsl_sf_alf_array_index(l: Tsize_t; m: Tsize_t; lmax: Tsize_t): Tsize_t; cdecl; external libgsl;

{$ENDIF read_interface}

{$IFDEF read_implementation}


{$ENDIF read_implementation}

