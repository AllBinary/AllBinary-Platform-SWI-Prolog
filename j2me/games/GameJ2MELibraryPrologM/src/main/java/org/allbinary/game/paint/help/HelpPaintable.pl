% Generated Code Do Not Modify

jclass('JcHelpPaintable', 'JcPaintable', ['JcUpdateMyFontInterface'], [f_displayInfo = null, f_updateMyFontProcessor = null, f_myFontProcessor = null, f_anchor = 0, f_title = null, f_inputInfo = null, f_basicColor = null, f_titleBeginWidth = 0, f_beginWidthArray = null, f_charHeight = 0], [], 'org.allbinary.game.paint.help', class).

jmethod('JcHelpPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcHelpPaintable', s, jnew, [l_title, l_backgroundBasicColor, l_basicColor],
    [ret(alloc('JcHelpPaintable', jinit_JcHelpPaintable, [l_title, l_backgroundBasicColor, l_basicColor], false))]).

jmethod('JcHelpPaintable', i, jinit_JcHelpPaintable, [l_title, l_backgroundBasicColor, l_basicColor],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_displayInfo), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_updateMyFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor)),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT')),
        set(fld(this, f_inputInfo), send(scall('JcStringUtil', jm_getInstance, []), jm_getArrayInstance, [])),
        set(fld(this, f_beginWidthArray), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY)),
        set(fld(this, f_title), l_title),
        set(fld(this, f_basicColor), l_basicColor)]).

    
jmethod('JcHelpPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_titleBeginWidth), bin(i, shr, send(l_font, jm_stringWidth, [fld(this, f_title)]), 1)),
        set(fld(this, f_charHeight), send(l_font, jm_getHeight, [])),
        local(l_size, alen(fld(this, f_inputInfo))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_beginWidthArray), l_index), bin(i, shr, send(l_font, jm_stringWidth, [idx(fld(this, f_inputInfo), l_index)]), 1))]),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcHelpPaintable', i, jm_setInputInfoP, [l_inputInfo],
    [nop,
        set(fld(this, f_inputInfo), l_inputInfo),
        set(fld(this, f_beginWidthArray), newarr([alen(fld(this, f_inputInfo))], 0)),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor))]).

    
jmethod('JcHelpPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        local(l_halfWidth, send(fld(this, f_displayInfo), jm_getLastHalfWidth, [])),
        do(send(l_graphics, jm_setColor, [send(fld(this, f_basicColor), jm_intValue, [])])),
        do(send(l_graphics, jm_drawString, [fld(this, f_title), bin(i, sub, l_halfWidth, fld(this, f_titleBeginWidth)), fld(this, f_charHeight), fld(this, f_anchor)])),
        local(l_size, alen(fld(this, f_inputInfo))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_graphics, jm_drawString, [idx(fld(this, f_inputInfo), l_index), bin(i, sub, l_halfWidth, idx(fld(this, f_beginWidthArray), l_index)), bin(i, mul, bin(i, add, l_index, 3), fld(this, f_charHeight)), fld(this, f_anchor)]))])]).

