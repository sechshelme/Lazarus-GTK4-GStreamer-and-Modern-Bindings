{$IFDEF read_interface}

function glmc_ray_triangle(origin: Tvec3; direction: Tvec3; v0: Tvec3; v1: Tvec3; v2: Tvec3; d: Psingle): Boolean; cdecl; external libcglm;
function glmc_ray_sphere(origin: Tvec3; dir: Tvec3; s: Tvec4; t1: Psingle; t2: Psingle): Boolean; cdecl; external libcglm;
procedure glmc_ray_at(orig: Tvec3; dir: Tvec3; t: single; point: Tvec3); cdecl; external libcglm;

// === Konventiert am: 16-2-26 19:43:53 ===

{$ENDIF read_interface}

{$IFDEF read_implementation}

{$ENDIF read_implementation}

