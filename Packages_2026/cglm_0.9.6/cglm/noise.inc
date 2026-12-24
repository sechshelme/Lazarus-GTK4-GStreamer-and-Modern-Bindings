{$IFDEF read_interface}

function glmc_perlin_vec4(point: Tvec4): single; cdecl; external libcglm;
function glmc_perlin_vec3(point: Tvec3): single; cdecl; external libcglm;
function glmc_perlin_vec2(point: Tvec2): single; cdecl; external libcglm;

{$ENDIF read_interface}


{$IFDEF read_implementation}

{$ENDIF read_implementation}

