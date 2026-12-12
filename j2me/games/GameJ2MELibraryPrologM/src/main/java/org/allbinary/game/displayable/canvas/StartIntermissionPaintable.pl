% Generated Code Do Not Modify

jclass('JcStartIntermissionPaintable', 'JcInitUpdatePaintable', ['JcUpdateMyFontInterface'], [f_fontDebugFactory = null, f_basicSetColorUtil = null, f_gameCanvas = null, f_stringArray = null, f_fontSize = 0, f_font = null, f_lastWidth = null, f_updateMyFontProcessor = null, f_myFontProcessor = null, f_basicColor = null, f_color = 0, f_lineYOffsetArray = null, f_hasChanged = false, f_anchor = 0, f_fontHeightP = 0, f_BEGIN_LEVEL = null, f_EMPTY_STRING = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcStartIntermissionPaintable', s, jclinit, [],
    [nop,
        do(scall('JcInitUpdatePaintable', jclinit, []))]).

    
jmethod('JcStartIntermissionPaintable', s, jnew, [l_gameCanvas, l_stringArray, l_basicColor, l_font],
    [ret(alloc('JcStartIntermissionPaintable', jinit_JcStartIntermissionPaintable, [l_gameCanvas, l_stringArray, l_basicColor, l_font], false))]).

jmethod('JcStartIntermissionPaintable', i, jinit_JcStartIntermissionPaintable, [l_gameCanvas, l_stringArray, l_basicColor, l_font],
    [nop,
        do(nv(this, 'JcInitUpdatePaintable', jinit_JcInitUpdatePaintable, [])),
        set(fld(this, f_fontDebugFactory), scall('JcFontDebugFactory', jm_getInstance, [])),
        set(fld(this, f_basicSetColorUtil), scall('JcBasicColorSetUtil', jm_getInstance, [])),
        set(fld(this, f_updateMyFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor)),
        set(fld(this, f_basicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK)),
        set(fld(this, f_lineYOffsetArray), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY)),
        set(fld(this, f_hasChanged), true),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT')),
        set(fld(this, f_BEGIN_LEVEL), "Begin Level "),
        set(fld(this, f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_gameCanvas), l_gameCanvas),
        set(fld(this, f_stringArray), l_stringArray),
        set(fld(this, f_lastWidth), newarr([alen(fld(this, f_stringArray))], 0)),
        do(send(this, jm_setBasicColorP, [l_basicColor])),
        set(fld(this, f_color), send(l_basicColor, jm_intValue, [])),
        set(fld(this, f_fontSize), send(l_font, jm_getSize, [])),
        set(fld(this, f_font), l_font)]).

    
jmethod('JcStartIntermissionPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_fontHeightP), send(l_font, jm_getHeight, [])),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcStartIntermissionPaintable', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        local(l_existingFont, send(l_graphics, jm_getFont, [])),
        do(send(fld(this, f_fontDebugFactory), jm_setFont, [fld(this, f_font), l_graphics])),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP3, [l_graphics, fld(this, f_basicColor), fld(this, f_color)])),
        local(l_beginWidth, 0),
        for([local(l_index, bin(i, sub, alen(fld(this, f_lineYOffsetArray)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            if(fld(this, f_hasChanged), [
                set(idx(fld(this, f_lastWidth), l_index), bin(i, shr, send(send(l_graphics, jm_getFont, []), jm_stringWidth, [idx(fld(this, f_stringArray), l_index)]), 1))], []),
            set(l_beginWidth, idx(fld(this, f_lastWidth), l_index)),
            do(send(l_graphics, jm_drawString, [idx(fld(this, f_stringArray), l_index), bin(i, sub, send(l_displayInfo, jm_getLastHalfWidth, []), l_beginWidth), bin(i, sub, send(l_displayInfo, jm_getLastHalfHeight, []), idx(fld(this, f_lineYOffsetArray), l_index)), fld(this, f_anchor)]))]),
        set(fld(this, f_hasChanged), false),
        do(send(fld(this, f_fontDebugFactory), jm_setFont, [l_existingFont, l_graphics]))]).

    
jmethod('JcStartIntermissionPaintable', i, jm_update, [],
    [nop,
        local(l_level, send(send(send(fld(this, f_gameCanvas), jm_getLayerManager, []), jm_getGameInfo, []), jm_getCurrentLevel, [])),
        set(idx(fld(this, f_stringArray), 0), send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_BEGIN_LEVEL)]), jm_appendint, [l_level]), jm_toString, [])),
        for([local(l_index, bin(i, sub, alen(fld(this, f_stringArray)), 1))], cmp(ge, l_index, 1), [do(pre(l_index, i, -1))], [
            set(idx(fld(this, f_stringArray), l_index), fld(this, f_EMPTY_STRING))])]).

    
jmethod('JcStartIntermissionPaintable', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        set(fld(this, f_basicColor), l_basicColor)]).

    
jmethod('JcStartIntermissionPaintable', i, jm_getBasicColorP, [],
    [nop,
        ret(fld(this, f_basicColor))]).

