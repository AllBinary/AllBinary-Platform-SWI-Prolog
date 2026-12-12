% Generated Code Do Not Modify

jclass('JcVelocityWidget', 'JcBasicHud', [], [f_KILOMETERS_PER_HOUR_STR = null, f_totalChars = 0, f_velocity = 0, f_maxVelocity = 0, f_string = null, f_totalDigits = 0, f_powerOfTenVelocity = 0, f_primitiveLongUtil = null, f_offset = 0, f_offset2 = 0], [], 'org.allbinary.game.layer.hud.basic', class).

jmethod('JcVelocityWidget', s, jclinit, [],
    [nop,
        do(scall('JcBasicHud', jclinit, []))]).

    
jmethod('JcVelocityWidget', s, jnew, [l_powerOfTenVelocity, l_location, l_direction, l_basicColor],
    [ret(alloc('JcVelocityWidget', jinit_JcVelocityWidget, [l_powerOfTenVelocity, l_location, l_direction, l_basicColor], false))]).

jmethod('JcVelocityWidget', i, jinit_JcVelocityWidget, [l_powerOfTenVelocity, l_location, l_direction, l_basicColor],
    [nop,
        do(nv(this, 'JcBasicHud', jinit_JcBasicHud, [l_location, l_direction, 2, l_basicColor])),
        set(fld(this, f_KILOMETERS_PER_HOUR_STR), arr([32, 107, 109, 47, 104])),
        set(fld(this, f_totalChars), alen(fld(this, f_KILOMETERS_PER_HOUR_STR))),
        set(fld(this, f_string), fld(scall('JcPrimitiveLongSingleton', jm_getInstance, []), f_ZERO)),
        set(fld(this, f_totalDigits), 1),
        set(fld(this, f_offset), 0),
        set(fld(this, f_offset2), 0),
        set(fld(this, f_powerOfTenVelocity), l_powerOfTenVelocity),
        set(fld(this, f_maxVelocity), l_powerOfTenVelocity),
        set(fld(this, f_velocity), 0),
        set(fld(this, f_primitiveLongUtil), scall('JcPrimitiveLongUtil', jm_createPowerOfTen, [l_powerOfTenVelocity])),
        set(fld(this, f_updateMaxHeight), 14)]).

    
jmethod('JcVelocityWidget', i, jm_updateMeasurement, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcBasicHud', jm_updateMeasurement, [l_graphics]))], []),
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_updateMaxWidth), bin(i, mul, send(l_font, jm_getSize, []), bin(i, add, bin(i, add, 5, send(scall('JcMathUtil', jm_getInstance, []), jm_getTotalDigits, [fld(this, f_powerOfTenVelocity)])), 1))),
        do(sup(this, 'JcBasicHud', jm_updateMeasurement, [l_graphics])),
        set(fld(this, f_offset), bin(i, add, scall('JcMyFontProcessor', jm_defaultStringWidth, [l_font, send(fld(this, f_primitiveLongUtil), jm_getMaxDigits, [])]), scall('JcMyFontProcessor', jm_defaultStringWidth, [l_font, 2]))),
        set(fld(this, f_offset2), bin(i, sub, bin(i, sub, fld(this, f_offset), scall('JcMyFontProcessor', jm_defaultStringWidth, [l_font, fld(this, f_totalDigits)])), scall('JcMyFontProcessor', jm_defaultStringWidth, [l_font, 2])))]).

    
jmethod('JcVelocityWidget', i, jm_get, [],
    [nop,
        ret(fld(this, f_velocity))]).

    
jmethod('JcVelocityWidget', i, jm_add, [l_value],
    [nop,
        do(send(this, jm_set, [bin(i, add, fld(this, f_velocity), l_value)]))]).

    
jmethod('JcVelocityWidget', i, jm_set, [l_value],
    [nop,
        local(l_lastVelocity, fld(this, f_velocity)),
        set(fld(this, f_velocity), l_value),
        if(cmp(gt, fld(this, f_velocity), fld(this, f_maxVelocity)), [
            set(fld(this, f_velocity), 0)], []),
        if(ne(l_lastVelocity, fld(this, f_velocity)), [
            set(fld(this, f_string), send(fld(this, f_primitiveLongUtil), jm_getCharArray, [bin(i, mul, fld(this, f_velocity), 18)])),
            if(send(scall('JcOpenGLFeatureUtil', jm_getInstance, []), jm_isAnyThreed, []), [
                set(fld(this, f_totalDigits), bin(i, add, send(fld(this, f_primitiveLongUtil), jm_getCurrentTotalDigits, []), 1))], [
                set(fld(this, f_totalDigits), send(fld(this, f_primitiveLongUtil), jm_getCurrentTotalDigits, []))]),
            set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor))], [])]).

    
jmethod('JcVelocityWidget', i, jm_reduce, [l_value],
    [nop,
        do(send(this, jm_set, [bin(i, sub, fld(this, f_velocity), l_value)]))]).

    
jmethod('JcVelocityWidget', i, jm_paint, [l_graphics],
    [nop,
        do(sup(this, 'JcBasicHud', jm_paintDXY, [l_graphics, fld(this, f_string), 0, fld(this, f_totalDigits), fld(this, f_KILOMETERS_PER_HOUR_STR), 0, fld(this, f_totalChars), fld(this, f_offset2), fld(this, f_offset)]))]).

