% Generated Code Do Not Modify

jclass('JcSimpleTextPaintable', 'JcPaintable', ['JcUpdateMyFontInterface'], [f_displayInfoSingleton = null, f_updateMyFontProcessor = null, f_myFontProcessor = null, f_text = null, f_basicColor = null, f_topScoresWidth = 0, f_fontHeight = 0, f_anchor = 0], [], 'org.allbinary.graphics.paint', class).

jmethod('JcSimpleTextPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcSimpleTextPaintable', s, jnew, [l_text, l_basicColor],
    [ret(alloc('JcSimpleTextPaintable', jinit_JcSimpleTextPaintable, [l_text, l_basicColor], false))]).

jmethod('JcSimpleTextPaintable', i, jinit_JcSimpleTextPaintable, [l_text, l_basicColor],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_displayInfoSingleton), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_updateMyFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor)),
        set(fld(this, f_topScoresWidth), 0),
        set(fld(this, f_fontHeight), 0),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT')),
        set(fld(this, f_text), l_text),
        set(fld(this, f_basicColor), l_basicColor)]).

    
jmethod('JcSimpleTextPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_topScoresWidth), bin(i, shr, send(l_font, jm_stringWidth, [fld(this, f_text)]), 1)),
        set(fld(this, f_fontHeight), send(l_font, jm_getHeight, [])),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcSimpleTextPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        local(l_width, idx(send(fld(this, f_displayInfoSingleton), jm_getLast, []), fld(fld(this, f_displayInfoSingleton), f_WIDTH))),
        do(send(l_graphics, jm_setColor, [send(send(this, jm_getBasicColorP, []), jm_intValue, [])])),
        do(send(l_graphics, jm_drawString, [fld(this, f_text), bin(i, sub, bin(i, shr, l_width, 1), fld(this, f_topScoresWidth)), fld(this, f_fontHeight), fld(this, f_anchor)]))]).

    
jmethod('JcSimpleTextPaintable', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        if(any([and(ne(l_basicColor, null), not(inst(l_basicColor, 'JcBasicColor')))]), [ret(sup(this, 'JcPaintable', jm_setBasicColorP, [l_basicColor]))], []),
        set(fld(this, f_basicColor), l_basicColor)]).

    
jmethod('JcSimpleTextPaintable', i, jm_getBasicColorP, [],
    [nop,
        ret(fld(this, f_basicColor))]).

    
jmethod('JcSimpleTextPaintable', i, jm_setText, [l_text],
    [nop,
        set(fld(this, f_text), l_text),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor))]).

    
jmethod('JcSimpleTextPaintable', i, jm_getText, [],
    [nop,
        ret(fld(this, f_text))]).

