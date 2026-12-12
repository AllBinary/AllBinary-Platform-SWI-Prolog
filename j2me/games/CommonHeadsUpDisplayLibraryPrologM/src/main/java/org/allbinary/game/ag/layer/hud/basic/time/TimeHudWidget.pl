% Generated Code Do Not Modify

jclass('JcTimeHudWidget', 'JcBasicHud', [], [f_TIME_STRING = null, f_TIME_CHAR_ARRAY = null, f_offset = 0, f_string = null, f_totalDigits = 0, f_timer = null], [], 'org.allbinary.game.ag.layer.hud.basic.time', class).

jmethod('JcTimeHudWidget', s, jclinit, [],
    [nop,
        do(scall('JcBasicHud', jclinit, []))]).

    
jmethod('JcTimeHudWidget', s, jm_getInstance, [l_location, l_direction, l_basicColor, l_timer],
    [nop,
        ret(new('JcTimeHudWidget', [l_location, l_direction, 2, l_basicColor, l_timer]))]).

    
jmethod('JcTimeHudWidget', s, jnew, [l_location, l_direction, l_bufferZone, l_basicColor, l_timer],
    [ret(alloc('JcTimeHudWidget', jinit_JcTimeHudWidget, [l_location, l_direction, l_bufferZone, l_basicColor, l_timer], false))]).

jmethod('JcTimeHudWidget', i, jinit_JcTimeHudWidget, [l_location, l_direction, l_bufferZone, l_basicColor, l_timer],
    [nop,
        do(nv(this, 'JcBasicHud', jinit_JcBasicHud, [l_location, l_direction, l_bufferZone, l_basicColor])),
        set(fld(this, f_TIME_STRING), "Time "),
        set(fld(this, f_TIME_CHAR_ARRAY), arr([84, 105, 109, 101, 32])),
        set(fld(this, f_string), fld(scall('JcPrimitiveLongSingleton', jm_getInstance, []), f_ZERO)),
        set(fld(this, f_totalDigits), 1),
        set(fld(this, f_timer), l_timer),
        do(send(this, jm_set, [])),
        set(fld(this, f_updateMaxHeight), 14)]).

    
jmethod('JcTimeHudWidget', i, jm_updateMeasurement, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcBasicHud', jm_updateMeasurement, [l_graphics]))], []),
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_updateMaxWidth), bin(i, mul, send(l_font, jm_getSize, []), 5)),
        set(fld(this, f_offset), bin(i, add, send(l_font, jm_stringWidth, [fld(this, f_TIME_STRING)]), scall('JcMyFontProcessor', jm_defaultStringWidth, [l_font, 3]))),
        do(sup(this, 'JcBasicHud', jm_updateMeasurement, [l_graphics]))]).

    
jmethod('JcTimeHudWidget', i, jm_update, [],
    [nop,
        do(send(fld(this, f_timer), jm_update, [])),
        do(send(this, jm_set, []))]).

    
jmethod('JcTimeHudWidget', i, jm_set, [],
    [nop,
        set(fld(this, f_string), send(fld(this, f_timer), jm_getTimeChars, [])),
        set(fld(this, f_totalDigits), send(fld(this, f_timer), jm_getCurrentTotalDigits, []))]).

    
jmethod('JcTimeHudWidget', i, jm_getTimer, [],
    [nop,
        ret(fld(this, f_timer))]).

    
jmethod('JcTimeHudWidget', i, jm_paint, [l_graphics],
    [nop,
        do(sup(this, 'JcBasicHud', jm_paintDX, [l_graphics, fld(this, f_TIME_CHAR_ARRAY), 0, alen(fld(this, f_TIME_CHAR_ARRAY)), fld(this, f_string), 0, fld(this, f_totalDigits), fld(this, f_offset)]))]).

