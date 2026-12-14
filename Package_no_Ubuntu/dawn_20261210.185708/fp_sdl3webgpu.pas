unit fp_sdl3webgpu;

interface

uses
  SDL3,
  fp_webgpu;

function SDL_GetWGPUSurface(inst: TWGPUInstance; window: PSDL_Window): TWGPUSurface;

implementation

function SDL_GetWGPUSurface(inst: TWGPUInstance; window: PSDL_Window): TWGPUSurface;
var
  props: TSDL_PropertiesID;
  desc: TWGPUSurfaceDescriptor;
  {$IFDEF WINDOWS}
  hwnd: Pointer;
  srcWin: TWGPUSurfaceSourceWindowsHWND;
  {$ENDIF}
  {$IFDEF LINUX}
  x11_display: Pointer;
  x11_window: uint64;
  srcX11: TWGPUSurfaceSourceXlibWindow;
  wl_display, wl_surface: Pointer;
  srcWayland: TWGPUSurfaceSourceWaylandSurface;
  {$ENDIF}
begin
  Result := nil;
  props := SDL_GetWindowProperties(window);
  if props = 0 then begin
    Exit;
  end;

  FillChar(desc, SizeOf(desc), 0);

  {$IFDEF WINDOWS}
  hwnd := SDL_GetPointerProperty(props, SDL_PROP_WINDOW_WIN32_HWND_POINTER, nil);
  if hwnd <> nil then begin
    FillChar(srcWin, SizeOf(srcWin), 0);
    srcWin.chain.sType := WGPUSType_SurfaceSourceWindowsHWND;
    srcWin.hinstance := SDL_GetPointerProperty(props, SDL_PROP_WINDOW_WIN32_INSTANCE_POINTER, nil);
    srcWin.hwnd := hwnd;

    desc.nextInChain := @srcWin.chain;
    Result := wgpuInstanceCreateSurface(inst, @desc);
  end;
  {$ENDIF}

  {$IFDEF LINUX}
  case string(SDL_GetCurrentVideoDriver) of
    'wayland': begin
      WriteLn('--- Wayland ---');
      wl_display := SDL_GetPointerProperty(props, SDL_PROP_WINDOW_WAYLAND_DISPLAY_POINTER, nil);
      wl_surface := SDL_GetPointerProperty(props, SDL_PROP_WINDOW_WAYLAND_SURFACE_POINTER, nil);
      if (wl_display <> nil) and (wl_surface <> nil) then begin
        FillChar(srcWayland, SizeOf(srcWayland), 0);
        srcWayland.chain.sType := WGPUSType_SurfaceSourceWaylandSurface;
        srcWayland.display := wl_display;
        srcWayland.surface := wl_surface;

        desc.nextInChain := @srcWayland.chain;
        Result := wgpuInstanceCreateSurface(inst, @desc);
      end;
    end;
    'x11': begin
      WriteLn('--- X11 ---');
      x11_display := SDL_GetPointerProperty(props, SDL_PROP_WINDOW_X11_DISPLAY_POINTER, nil);
      x11_window := uint64(SDL_GetNumberProperty(props, SDL_PROP_WINDOW_X11_WINDOW_NUMBER, 0));
      if (x11_display <> nil) and (x11_window <> 0) then begin
        FillChar(srcX11, SizeOf(srcX11), 0);
        srcX11.chain.sType := WGPUSType_SurfaceSourceXlibWindow;
        srcX11.display := x11_display;
        srcX11.window := x11_window;

        desc.nextInChain := @srcX11.chain;
        Result := wgpuInstanceCreateSurface(inst, @desc);
      end;
    end;
  end;
    {$ENDIF}
end;

end.
