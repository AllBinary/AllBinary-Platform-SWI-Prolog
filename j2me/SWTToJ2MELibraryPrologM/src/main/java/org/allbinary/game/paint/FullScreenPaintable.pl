% Generated Code Do Not Modify

jclass('JcFullScreenPaintable', 'JcPaintable', ['JcUpdateMyFontInterface'], [f_displayInfo = null, f_myFontProcessor = null, f_FULLSCREEN_TEXT = null, f_anchor = 0, f_Y = 0, f_beginWidth = 0], [], 'org.allbinary.game.paint', class).

jmethod('JcFullScreenPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcFullScreenPaintable', s, jm_getInstance, [],
    [nop,
        ret(new('JcFullScreenPaintable', []))]).

    
jmethod('JcFullScreenPaintable', s, jnew, [],
    [ret(alloc('JcFullScreenPaintable', jinit_JcFullScreenPaintable, [], false))]).

jmethod('JcFullScreenPaintable', i, jinit_JcFullScreenPaintable, [],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_displayInfo), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_FULLSCREEN_TEXT), "F11 - Toggle Fullscreen"),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT'))]).

    
jmethod('JcFullScreenPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_Y), bin(i, mul, 4, send(l_font, jm_getHeight, []))),
        set(fld(this, f_beginWidth), bin(i, shr, send(l_font, jm_stringWidth, [fld(this, f_FULLSCREEN_TEXT)]), 1)),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcFullScreenPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        local(l_halfWidth, send(fld(this, f_displayInfo), jm_getLastHalfWidth, [])),
        local(l_height, send(fld(this, f_displayInfo), jm_getLastHeight, [])),
        do(send(l_graphics, jm_drawString, [fld(this, f_FULLSCREEN_TEXT), bin(i, sub, l_halfWidth, fld(this, f_beginWidth)), bin(i, sub, l_height, fld(this, f_Y)), fld(this, f_anchor)]))]).

