% Generated Code Do Not Modify

jclass('JcLevelHudWidget', 'JcBasicHud', ['JcPaintableInterface'], [f_level = 0, f_maxlevel = 0, f_levelString = null, f_levelNumberCharArray = null, f_levelNumberTotalDigits = 0, f_offset = 0, f_primitiveLongUtil = null], [], 'org.allbinary.game.ag.layer.hud.basic.level', class).

jmethod('JcLevelHudWidget', s, jclinit, [],
    [nop,
        do(scall('JcBasicHud', jclinit, []))]).

    
jmethod('JcLevelHudWidget', s, jm_createHud, [l_maxlevel, l_location, l_direction],
    [nop,
        ret(new('JcLevelHudWidget', [l_maxlevel, l_location, l_direction]))]).

    
jmethod('JcLevelHudWidget', s, jnew, [l_maxlevel, l_location, l_direction],
    [ret(alloc('JcLevelHudWidget', jinit_JcLevelHudWidget, [l_maxlevel, l_location, l_direction], false))]).

jmethod('JcLevelHudWidget', i, jinit_JcLevelHudWidget, [l_maxlevel, l_location, l_direction],
    [nop,
        do(nv(this, 'JcBasicHud', jinit_JcBasicHud, [l_location, l_direction, 2, fld(scall('JcBasicColorFactory', jm_getInstance, []), f_GREY)])),
        set(fld(this, f_levelNumberCharArray), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_CHAR_ARRAY)),
        set(fld(this, f_primitiveLongUtil), scall('JcPrimitiveLongUtil', jm_createPowerOfTen, [1000])),
        local(l_LEVEL, "Lv "),
        set(fld(this, f_levelString), send(l_LEVEL, jm_toCharArray, [])),
        set(fld(this, f_maxlevel), l_maxlevel),
        set(fld(this, f_level), l_maxlevel),
        do(send(this, jm_update, [])),
        set(fld(this, f_updateMaxHeight), 14)]).

    
jmethod('JcLevelHudWidget', i, jm_updateMeasurement, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcBasicHud', jm_updateMeasurement, [l_graphics]))], []),
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_updateMaxWidth), bin(i, mul, send(l_font, jm_getSize, []), 4)),
        set(fld(this, f_offset), bin(i, add, send(l_font, jm_charsWidth, [fld(this, f_levelString), 0, alen(fld(this, f_levelString))]), send(l_font, jm_getSize, []))),
        do(sup(this, 'JcBasicHud', jm_updateMeasurement, [l_graphics]))]).

    
jmethod('JcLevelHudWidget', i, jm_update, [],
    [nop,
        set(fld(this, f_levelNumberCharArray), send(fld(this, f_primitiveLongUtil), jm_getCharArray, [fld(this, f_level)])),
        set(fld(this, f_levelNumberTotalDigits), send(fld(this, f_primitiveLongUtil), jm_getCurrentTotalDigits, []))]).

    
jmethod('JcLevelHudWidget', i, jm_setLevel, [l_level],
    [nop,
        set(fld(this, f_level), l_level),
        do(send(this, jm_update, []))]).

    
jmethod('JcLevelHudWidget', i, jm_nextLevel, [],
    [nop,
        do(pre(fld(this, f_level), i, 1)),
        do(send(this, jm_update, []))]).

    
jmethod('JcLevelHudWidget', i, jm_previousLevel, [],
    [nop,
        do(pre(fld(this, f_level), i, -1)),
        if(cmp(lt, fld(this, f_level), 0), [
            set(fld(this, f_level), 0)], []),
        do(send(this, jm_update, []))]).

    
jmethod('JcLevelHudWidget', i, jm_isComplete, [],
    [nop,
        if(cmp(le, fld(this, f_level), fld(this, f_maxlevel)), [
            ret(false)], [
            ret(true)])]).

    
jmethod('JcLevelHudWidget', i, jm_paint, [l_graphics],
    [nop,
        do(sup(this, 'JcBasicHud', jm_paintDX, [l_graphics, fld(this, f_levelString), 0, alen(fld(this, f_levelString)), fld(this, f_levelNumberCharArray), 0, fld(this, f_levelNumberTotalDigits), fld(this, f_offset)]))]).

    
jmethod('JcLevelHudWidget', i, jm_paintThreed, [l_graphics],
    [nop]).

