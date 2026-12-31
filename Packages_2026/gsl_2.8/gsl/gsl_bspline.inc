{$IFDEF read_interface}

type
  Tgsl_bspline_workspace = record
    spline_order: Tsize_t;
    nbreak: Tsize_t;
    ncontrol: Tsize_t;
    knots: Pgsl_vector;
    deltal: Pgsl_vector;
    deltar: Pgsl_vector;
    B: Pgsl_vector;
    XTX: Pgsl_matrix;
    R: Pgsl_matrix;
    work: Pgsl_vector;
    A: Pgsl_matrix;
    dB: Pgsl_matrix;
    icache: Tsize_t;
  end;
  Pgsl_bspline_workspace = ^Tgsl_bspline_workspace;

function gsl_bspline_alloc(k: Tsize_t; nbreak: Tsize_t): Pgsl_bspline_workspace; cdecl; external libgsl;
function gsl_bspline_alloc_ncontrol(spline_order: Tsize_t; ncontrol: Tsize_t): Pgsl_bspline_workspace; cdecl; external libgsl;
procedure gsl_bspline_free(w: Pgsl_bspline_workspace); cdecl; external libgsl;

function gsl_bspline_ncontrol(w: Pgsl_bspline_workspace): Tsize_t; cdecl; external libgsl;
function gsl_bspline_order(w: Pgsl_bspline_workspace): Tsize_t; cdecl; external libgsl;
function gsl_bspline_nbreak(w: Pgsl_bspline_workspace): Tsize_t; cdecl; external libgsl;
function gsl_bspline_breakpoint(i: Tsize_t; w: Pgsl_bspline_workspace): double; cdecl; external libgsl;
function gsl_bspline_greville_abscissa(i: Tsize_t; w: Pgsl_bspline_workspace): double; cdecl; external libgsl;

function gsl_bspline_init_augment(breakpts: Pgsl_vector; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_init_uniform(a: double; b: double; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_init_periodic(a: double; b: double; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_init(t: Pgsl_vector; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_proj_rhs(F: Pgsl_function; y: Pgsl_vector; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;

function gsl_bspline_find_interval(x: double; flag: Plongint; w: Pgsl_bspline_workspace): Tsize_t; inline;

function gsl_bspline_calc(x: double; c: Pgsl_vector; result: Pdouble; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_calc_deriv(x: double; c: Pgsl_vector; nderiv: Tsize_t; result: Pdouble; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_vector_calc(x: double; c: Pgsl_matrix; result: Pgsl_vector; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_vector_calc_deriv(x: double; c: Pgsl_matrix; nderiv: Tsize_t; result: Pgsl_vector; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;

function gsl_bspline_eval_basis(x: double; B: Pgsl_vector; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_basis(x: double; Bk: Pgsl_vector; istart: Psize_t; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_eval_deriv_basis(x: double; nderiv: Tsize_t; dB: Pgsl_matrix; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_basis_deriv(x: double; nderiv: Tsize_t; dB: Pgsl_matrix; istart: Psize_t; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_init_greville(abscissae: Pgsl_vector; w: Pgsl_bspline_workspace; abserr: Pdouble): longint; cdecl; external libgsl;

function gsl_bspline_gram(nderiv: Tsize_t; G: Pgsl_matrix; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_gram_interval(a: double; b: double; nderiv: Tsize_t; G: Pgsl_matrix; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_oprod(nderiv: Tsize_t; x: double; A: Pgsl_matrix; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;

function gsl_bspline_calc_integ(a: double; b: double; c: Pgsl_vector; result: Pdouble; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_basis_integ(a: double; b: double; bint: Pgsl_vector; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;

function gsl_bspline_init_interp(x: Pgsl_vector; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_init_hermite(nderiv: Tsize_t; x: Pgsl_vector; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_col_interp(tau: Pgsl_vector; XB: Pgsl_matrix; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_interp_chermite(x: Pgsl_vector; y: Pgsl_vector; dy: Pgsl_vector; c: Pgsl_vector; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;

function gsl_bspline_lssolve(x: Pgsl_vector; y: Pgsl_vector; c: Pgsl_vector; chisq: Pdouble; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_wlssolve(x: Pgsl_vector; y: Pgsl_vector; wts: Pgsl_vector; c: Pgsl_vector; chisq: Pdouble; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_lsnormal(x: Pgsl_vector; y: Pgsl_vector; wts: Pgsl_vector; XTy: Pgsl_vector; XTX: Pgsl_matrix; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_lsnormalm(x: Pgsl_vector; Y: Pgsl_matrix; wts: Pgsl_vector; XTY: Pgsl_matrix; XTX: Pgsl_matrix; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_plssolve(x: Pgsl_vector; y: Pgsl_vector; c: Pgsl_vector; chisq: Pdouble; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_pwlssolve(x: Pgsl_vector; y: Pgsl_vector; wts: Pgsl_vector; c: Pgsl_vector; chisq: Pdouble; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_plsqr(x: Pgsl_vector; y: Pgsl_vector; wts: Pgsl_vector; R: Pgsl_matrix; QTy: Pgsl_vector; rnorm: Pdouble; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_residuals(x: Pgsl_vector; y: Pgsl_vector; c: Pgsl_vector; r: Pgsl_vector; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_covariance(XTX: Pgsl_matrix; cov: Pgsl_matrix; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_rcond(XTX: Pgsl_matrix; rcond: Pdouble; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;
function gsl_bspline_err(x: double; nderiv: Tsize_t; cov: Pgsl_matrix; err: Pdouble; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl;

function gsl_bspline_ncoeffs(w: Pgsl_bspline_workspace): Tsize_t; cdecl; external libgsl; deprecated;
function gsl_bspline_knots(breakpts: Pgsl_vector; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl; deprecated;
function gsl_bspline_knots_uniform(a: double; b: double; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl; deprecated;
function gsl_bspline_eval(x: double; B: Pgsl_vector; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl; deprecated;
function gsl_bspline_deriv_eval(x: double; nderiv: Tsize_t; dB: Pgsl_matrix; w: Pgsl_bspline_workspace): longint; cdecl; external libgsl; deprecated;
function gsl_bspline_knots_greville(abscissae: Pgsl_vector; w: Pgsl_bspline_workspace; abserr: Pdouble): longint; cdecl; external libgsl; deprecated;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function gsl_bspline_find_interval(x: double; flag: Plongint; w: Pgsl_bspline_workspace): Tsize_t; inline;
var
  arr: Pdouble;
  ilo, ihi, i: Tsize_t;
begin
  arr := w^.knots^.data;
  ihi := w^.knots^.size - 1;

  if (arr[w^.icache] <= x) and (x < arr[w^.icache + 1]) then
  begin
    flag^ := 0;
    Exit(w^.icache);
  end
  else if x < arr^ then
  begin
    flag^ := -1;
    Exit(0);
  end
  else if x >= arr[ihi] then
  begin
    if x > arr[ihi] then
      flag^ := 1
    else
      flag^ := 0;

    while ihi > 0 do
    begin
      Dec(ihi);
      if arr[ihi] < arr[ihi + 1] then
        Break;
    end;
    Exit(ihi);
  end;

  flag^ := 0;
  ilo := 0;

  while ihi > ilo + 1 do
  begin
    i := (ihi + ilo) shr 1;
    if arr[i] > x then
      ihi := i
    else
      ilo := i;
  end;

  w^.icache := ilo;
  Result := ilo;
end;

{$ENDIF read_implementation}

