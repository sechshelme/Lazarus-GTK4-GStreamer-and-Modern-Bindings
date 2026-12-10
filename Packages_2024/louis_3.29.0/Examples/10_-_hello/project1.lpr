program project1;

uses
  fp_glib2,
  fp_liblouis;

  procedure PrintBrailleMatrix(buf: pwidechar; len: integer);
  const
    LeftDots: array[0..3] of Twidechar = (LOU_DOT_1, LOU_DOT_2, LOU_DOT_3, LOU_DOT_7);
    RightDots: array[0..3] of Twidechar = (LOU_DOT_4, LOU_DOT_5, LOU_DOT_6, LOU_DOT_8);
  var
    row, i: integer;
    dots: Twidechar;
  begin
    g_printf('3D-Punktmatrix (4x2 Raster):'#10);
    for row := 0 to 3 do begin
      for i := 0 to len - 1 do begin
        dots := buf[i];
        if (dots and LeftDots[row]) <> 0 then begin
          g_printf('● ');
        end else begin
          g_printf('· ');
        end;
        if (dots and RightDots[row]) <> 0 then begin
          g_printf('●   ');
        end else begin
          g_printf('·   ');
        end;
      end;
      g_printf(#10);
    end;
  end;

  procedure main;
  const
    utf8_input = 'ŸHallo Welt! 123 (ÄÖÜ)';
  var
    ucs4_in: Pgunichar;
    inlen_glong: Tglong = 0;
    inlen: integer;
    outlen: integer;
    res: longint;
    utf8_braille: Pgchar;
    outbuf: pwidechar;
  begin
    ucs4_in := g_utf8_to_ucs4(utf8_input, -1, nil, @inlen_glong, nil);
    inlen := inlen_glong;

    outlen := (inlen * 4) + 16;
    outbuf := g_malloc(SizeOf(Twidechar) * outlen);
    res := lou_translateString('de-g0.utb', ucs4_in, @inlen, outbuf, @outlen, nil, nil, dotsIO or ucBrl);

    if res = 1 then begin
      utf8_braille := g_ucs4_to_utf8(outbuf, outlen, nil, nil, nil);
      g_printf('Original: %s'#10, utf8_input);
      g_printf('Braille:  %s'#10, utf8_braille);
      PrintBrailleMatrix(outbuf, outlen);
      g_free(utf8_braille);
    end;

    g_free(outbuf);
    g_free(ucs4_in);
    lou_free();
  end;

begin
  main;
end.
