
  {$IFDEF read_struct}
type
  PGApplicationCommandLinePrivate = type Pointer;

  PGApplicationCommandLine = ^TGApplicationCommandLine;
  TGApplicationCommandLine = record
    parent_instance: TGObject;
    priv: PGApplicationCommandLinePrivate;
  end;

  PGApplicationCommandLineClass = ^TGApplicationCommandLineClass;
  TGApplicationCommandLineClass = record
    parent_class: TGObjectClass;
    print_literal: procedure(cmdline: PGApplicationCommandLine; message: Pgchar); cdecl;
    printerr_literal: procedure(cmdline: PGApplicationCommandLine; message: Pgchar); cdecl;
    get_stdin: function(cmdline: PGApplicationCommandLine): PGInputStream; cdecl;
    done: procedure(cmdline: PGApplicationCommandLine); cdecl;
    padding: array[0..9] of Tgpointer;
  end;
  {$ENDIF read_struct}

{$IFDEF read_function}
function g_application_command_line_get_type: TGType; cdecl; external libgio2;
function g_application_command_line_get_arguments(cmdline: PGApplicationCommandLine; argc: Plongint): PPgchar; cdecl; external libgio2;
function g_application_command_line_get_options_dict(cmdline: PGApplicationCommandLine): PGVariantDict; cdecl; external libgio2;
function g_application_command_line_get_stdin(cmdline: PGApplicationCommandLine): PGInputStream; cdecl; external libgio2;
function g_application_command_line_get_environ(cmdline: PGApplicationCommandLine): PPgchar; cdecl; external libgio2;
function g_application_command_line_getenv(cmdline: PGApplicationCommandLine; name: Pgchar): Pgchar; cdecl; external libgio2;
function g_application_command_line_get_cwd(cmdline: PGApplicationCommandLine): Pgchar; cdecl; external libgio2;
function g_application_command_line_get_is_remote(cmdline: PGApplicationCommandLine): Tgboolean; cdecl; external libgio2;
procedure g_application_command_line_print_literal(cmdline: PGApplicationCommandLine; message: Pgchar); cdecl; external libgio2;
procedure g_application_command_line_printerr_literal(cmdline: PGApplicationCommandLine; message: Pgchar); cdecl; external libgio2;
procedure g_application_command_line_print(cmdline: PGApplicationCommandLine; format: Pgchar); cdecl; varargs; external libgio2;
procedure g_application_command_line_printerr(cmdline: PGApplicationCommandLine; format: Pgchar); cdecl; varargs; external libgio2;
function g_application_command_line_get_exit_status(cmdline: PGApplicationCommandLine): longint; cdecl; external libgio2;
procedure g_application_command_line_set_exit_status(cmdline: PGApplicationCommandLine; exit_status: longint); cdecl; external libgio2;
function g_application_command_line_get_platform_data(cmdline: PGApplicationCommandLine): PGVariant; cdecl; external libgio2;
function g_application_command_line_create_file_for_arg(cmdline: PGApplicationCommandLine; arg: Pgchar): PGFile; cdecl; external libgio2;
procedure g_application_command_line_done(cmdline: PGApplicationCommandLine); cdecl; external libgio2;

// === Konventiert am: 26-6-26 16:28:02 ===

function G_TYPE_APPLICATION_COMMAND_LINE: TGType;
function G_APPLICATION_COMMAND_LINE(obj: Pointer): PGApplicationCommandLine;
function G_APPLICATION_COMMAND_LINE_CLASS(klass: Pointer): PGApplicationCommandLineClass;
function G_IS_APPLICATION_COMMAND_LINE(obj: Pointer): Tgboolean;
function G_IS_APPLICATION_COMMAND_LINE_CLASS(klass: Pointer): Tgboolean;
function G_APPLICATION_COMMAND_LINE_GET_CLASS(obj: Pointer): PGApplicationCommandLineClass;
{$ENDIF read_function}


{$IFDEF read_implementation}

function G_TYPE_APPLICATION_COMMAND_LINE: TGType;
begin
  G_TYPE_APPLICATION_COMMAND_LINE := g_application_command_line_get_type;
end;

function G_APPLICATION_COMMAND_LINE(obj: Pointer): PGApplicationCommandLine;
begin
  Result := PGApplicationCommandLine(g_type_check_instance_cast(obj, G_TYPE_APPLICATION_COMMAND_LINE));
end;

function G_APPLICATION_COMMAND_LINE_CLASS(klass: Pointer): PGApplicationCommandLineClass;
begin
  Result := PGApplicationCommandLineClass(g_type_check_class_cast(klass, G_TYPE_APPLICATION_COMMAND_LINE));
end;

function G_IS_APPLICATION_COMMAND_LINE(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, G_TYPE_APPLICATION_COMMAND_LINE);
end;

function G_IS_APPLICATION_COMMAND_LINE_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, G_TYPE_APPLICATION_COMMAND_LINE);
end;

function G_APPLICATION_COMMAND_LINE_GET_CLASS(obj: Pointer): PGApplicationCommandLineClass;
begin
  Result := PGApplicationCommandLineClass(PGTypeInstance(obj)^.g_class);
end;



{$ENDIF read_implementation}
