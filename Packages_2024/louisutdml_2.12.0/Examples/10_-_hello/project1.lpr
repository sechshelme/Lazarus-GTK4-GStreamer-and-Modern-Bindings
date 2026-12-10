program project1;

uses
  fp_glib2,
  fp_louis,
  fp_louisutdml;

  procedure PrintBrailleMatrix(buf: pwidechar; len: integer);
  const
    LeftDots: array[0..3] of Twidechar = (LOU_DOT_1, LOU_DOT_2, LOU_DOT_3, LOU_DOT_7);
    RightDots: array[0..3] of Twidechar = (LOU_DOT_4, LOU_DOT_5, LOU_DOT_6, LOU_DOT_8);
  var
    row, i, lineStart, lineEnd: integer;
    dots: Twidechar;
  begin
    g_printf('3D-Punktmatrix (4x2 Raster):'#10);
    lineStart := 0;

    while lineStart < len do begin
      lineEnd := lineStart;
      while (lineEnd < len) and (buf[lineEnd] <> 10) and (buf[lineEnd] <> 13) do begin
        Inc(lineEnd);
      end;

      if lineEnd > lineStart then begin
        for row := 0 to 3 do begin
          for i := lineStart to lineEnd - 1 do begin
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
        g_printf(#10);
      end else begin
        g_printf(#10);
      end;

      lineStart := lineEnd + 1;
      if (lineStart < len) and (buf[lineEnd] = 13) and (buf[lineStart] = 10) then begin
        Inc(lineStart);
      end;
    end;
  end;

  procedure main;
  const
    xml_data =
      '<?xml version="1.0" encoding="UTF-8"?>'#10 +
      '<html>'#10 +
      '  <body>'#10 +
      '    <h1>Kapitel 1</h1>'#10 +
      '    <p>Absatz <strong>fettem</strong> und <em>kursivem</em> Text.</p>'#10 +
      '    <ul>'#10 +
      '      <li>1. Punkt</li>'#10 +
      '      <li>2. Punkt</li>'#10 +
      '    </ul>'#10 +
      '  </body>'#10 +
      '</html>'#10;

    settings =
      'semanticFiles html.sem'#10 +
      'literaryTextTable unicode.dis,de-g0.utb'#10 +
      'cellsPerLine 40'#10 +
      'linesPerPage 25'#10;
  var
    outbuf: Pwidechar;
    inlen: integer;
    outlen: integer;
    res: integer;
    utf8_braille: Pgchar;
    begin
      inlen := Length(xml_data);

      outlen := (inlen * 4) + 256;
      outbuf := g_malloc(SizeOf(Twidechar) * outlen);

      res := lbu_translateString('preferences.cfg', xml_data, inlen, outbuf, @outlen, nil, settings, 0);

      if res = 1 then begin
        utf8_braille := g_ucs4_to_utf8(outbuf, outlen, nil, nil, nil);
        g_printf('Original: %s'#10, xml_data);
        g_printf('Braille:'#10'%s'#10, utf8_braille);
        PrintBrailleMatrix(outbuf, outlen);
        g_free(utf8_braille);
      end else begin
        g_printerr('Fehler bei der Übersetzung.'#10);
      end;

      g_free(outbuf);
      lbu_free();
    end;

begin
  main;
end.
