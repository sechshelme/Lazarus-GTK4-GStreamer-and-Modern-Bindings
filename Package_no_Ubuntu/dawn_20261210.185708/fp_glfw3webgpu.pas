unit fp_glfw3webgpu;

interface

uses
  {$IFDEF LINUX}
  x, xlib,
  {$ENDIF}
  {$IFDEF WINDOWS}
  Windows,
  {$ENDIF}
  fp_glfw3,
  fp_glfw3native,
  fp_webgpu;

const
  GLFW_ANY_PLATFORM     = $00060000;
  GLFW_PLATFORM_WIN32   = $00060001;
  GLFW_PLATFORM_COCOA   = $00060002;
  GLFW_PLATFORM_WAYLAND = $00060003;
  GLFW_PLATFORM_X11     = $00060004;
  GLFW_PLATFORM_NULL    = $00060005;

function glfwGetPlatform: Integer; cdecl; external libglfw;


function glfwCreateWindowWGPUSurface(inst: TWGPUInstance; win: PGLFWwindow): TWGPUSurface;

implementation

function glfwCreateWindowWGPUSurface(inst: TWGPUInstance; win: PGLFWwindow): TWGPUSurface;
var
  desc: TWGPUSurfaceDescriptor;
  {$IFDEF WINDOWS}
  srcWin: TWGPUSurfaceSourceWindowsHWND;
  wnd: HWND;
  {$ENDIF}
  {$IFDEF LINUX}
  srcX11: TWGPUSurfaceSourceXlibWindow;
  srcWayland: TWGPUSurfaceSourceWaylandSurface;
  {$ENDIF}
begin
  Result := nil;
  FillChar(desc, SizeOf(desc), 0);

  case glfwGetPlatform() of
    {$IFDEF WINDOWS}
    GLFW_PLATFORM_WIN32: begin
      wnd := glfwGetWin32Window(win);
      if wnd <> 0 then begin
        FillChar(srcWin, SizeOf(srcWin), 0);
        srcWin.chain.sType := WGPUSType_SurfaceSourceWindowsHWND;
        srcWin.hinstance := Pointer(GetModuleHandle(nil));
        srcWin.hwnd := Pointer(wnd);

        desc.nextInChain := @srcWin.chain;
        Result := wgpuInstanceCreateSurface(inst, @desc);
      end;
    end;
    {$ENDIF}

    {$IFDEF LINUX}
    GLFW_PLATFORM_WAYLAND: begin
      WriteLn('--- Wayland ---');
      FillChar(srcWayland, SizeOf(srcWayland), 0);
      srcWayland.chain.sType := WGPUSType_SurfaceSourceWaylandSurface;
      srcWayland.display := glfwGetWaylandDisplay();
      srcWayland.surface := glfwGetWaylandWindow(win);

      desc.nextInChain := @srcWayland.chain;
      Result := wgpuInstanceCreateSurface(inst, @desc);
    end;

    GLFW_PLATFORM_X11: begin
      WriteLn('--- Wayland ---');
      FillChar(srcX11, SizeOf(srcX11), 0);
      srcX11.chain.sType := WGPUSType_SurfaceSourceXlibWindow;
      srcX11.display := glfwGetX11Display();
      srcX11.window := glfwGetX11Window(win);

      desc.nextInChain := @srcX11.chain;
      Result := wgpuInstanceCreateSurface(inst, @desc);
    end;
    {$ENDIF}
  end;
end;

end.

