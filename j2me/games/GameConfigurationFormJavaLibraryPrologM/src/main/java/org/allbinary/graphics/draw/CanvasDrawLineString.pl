% Generated Code Do Not Modify

jclass('JcCanvasDrawLineString', 'JObject', ['JcUpdateMyFontInterface'], [f_drawStringUtil = null, f_myFontProcessor = null, f_x = 0, f_y = 0, f_fontHeight = 0], ['NULL_CANVAS_DRAW_LINE_STRING' = null], 'org.allbinary.graphics.draw', class).

jmethod('JcCanvasDrawLineString', s, jclinit, [],
    [nop,
        set(sf('JcCanvasDrawLineString', 'NULL_CANVAS_DRAW_LINE_STRING'), new('JcCanvasDrawLineString', [0, 0]))]).

    
jmethod('JcCanvasDrawLineString', s, jnew, [l_x, l_y],
    [ret(alloc('JcCanvasDrawLineString', jinit_JcCanvasDrawLineString, [l_x, l_y], false))]).

jmethod('JcCanvasDrawLineString', i, jinit_JcCanvasDrawLineString, [l_x, l_y],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_drawStringUtil), scall('JcDrawStringUtil', jm_getInstance, [])),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_fontHeight), 0),
        set(fld(this, f_x), l_x),
        set(fld(this, f_y), l_y)]).

    
jmethod('JcCanvasDrawLineString', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_fontHeight), send(l_font, jm_getHeight, [])),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcCanvasDrawLineString', i, jm_paint, [l_graphics, l_string, l_line],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(fld(this, f_drawStringUtil), jm_drawCenterString, [l_graphics, l_string, 0, send(l_string, jm_length, []), fld(this, f_x), bin(i, add, fld(this, f_y), bin(i, mul, l_line, fld(this, f_fontHeight)))]))]).

