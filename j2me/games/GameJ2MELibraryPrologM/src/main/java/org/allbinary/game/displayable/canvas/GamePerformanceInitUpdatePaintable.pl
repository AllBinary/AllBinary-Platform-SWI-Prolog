% Generated Code Do Not Modify

jclass('JcGamePerformanceInitUpdatePaintable', 'JcInitUpdatePaintable', ['JcUpdateMyFontInterface'], [f_halfHeight = 0, f_yArray = null, f_myFontProcessor = null, f_baseRefreshHelperCharArray = null, f_defaultStringWidth = 0, f_RED = 0], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcGamePerformanceInitUpdatePaintable', s, jclinit, [],
    [nop,
        do(scall('JcInitUpdatePaintable', jclinit, []))]).

jmethod('JcGamePerformanceInitUpdatePaintable', s, jnew, [],
    [ret(alloc('JcGamePerformanceInitUpdatePaintable', jinit_JcGamePerformanceInitUpdatePaintable, [], false))]).

jmethod('JcGamePerformanceInitUpdatePaintable', i, jinit_JcGamePerformanceInitUpdatePaintable, [],
    [do(nv(this, 'JcInitUpdatePaintable', jinit_JcInitUpdatePaintable, [])),
        set(fld(this, f_halfHeight), send(scall('JcDisplayInfoSingleton', jm_getInstance, []), jm_getLastHalfHeight, [])),
        set(fld(this, f_yArray), arr([bin(i, add, fld(this, f_halfHeight), 30), bin(i, add, fld(this, f_halfHeight), 30), bin(i, add, bin(i, add, fld(this, f_halfHeight), 30), 15), bin(i, add, bin(i, add, fld(this, f_halfHeight), 30), 15), bin(i, add, bin(i, add, fld(this, f_halfHeight), 30), 30), bin(i, add, bin(i, add, fld(this, f_halfHeight), 30), 30), bin(i, add, bin(i, add, fld(this, f_halfHeight), 30), 45), bin(i, add, bin(i, add, fld(this, f_halfHeight), 30), 45)])),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_baseRefreshHelperCharArray), newarr([0, 0], 0)),
        set(fld(this, f_RED), send(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_RED), jm_intValue, []))]).

    
jmethod('JcGamePerformanceInitUpdatePaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_defaultStringWidth), scall('JcMyFontProcessor', jm_defaultStringWidth, [l_font, 2])),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcGamePerformanceInitUpdatePaintable', i, jm_init, [],
    [nop]).

    
jmethod('JcGamePerformanceInitUpdatePaintable', i, jm_update, [],
    [nop,
        set(fld(this, f_baseRefreshHelperCharArray), send(scall('JcGameStatisticsFactory', jm_getInstance, []), jm_to2DCharArray, []))]).

    
jmethod('JcGamePerformanceInitUpdatePaintable', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(l_graphics, jm_setColor, [fld(this, f_RED)])),
        local(l_charArray, null),
        local(l_charArray2, null),
        local(l_size2, 0),
        local(l_size3, 0),
        local(l_size, bin(i, sub, alen(fld(this, f_baseRefreshHelperCharArray)), 2)),
        for([local(l_index, l_size)], cmp(ge, l_index, 0), [set(l_index, bin(i, sub, l_index, 2))], [
            set(l_charArray, idx(fld(this, f_baseRefreshHelperCharArray), l_index)),
            set(l_charArray2, idx(fld(this, f_baseRefreshHelperCharArray), bin(i, add, l_index, 1))),
            set(l_size2, alen(l_charArray)),
            set(l_size3, alen(l_charArray2)),
            do(send(l_graphics, jm_drawChars, [l_charArray, 0, l_size2, 0, idx(fld(this, f_yArray), l_index), 0])),
            do(send(l_graphics, jm_drawChars, [l_charArray2, 0, l_size3, bin(i, mul, l_size2, fld(this, f_defaultStringWidth)), idx(fld(this, f_yArray), bin(i, add, l_index, 1)), 0]))])]).

