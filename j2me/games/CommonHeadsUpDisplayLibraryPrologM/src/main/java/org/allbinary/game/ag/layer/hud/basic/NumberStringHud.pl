% Generated Code Do Not Modify

jclass('JcNumberStringHud', 'JcBasicHud', ['JcPaintableInterface'], [f_primitiveLongUtil = null, f_prependString = null, f_PREPEND_STRING = null, f_value = 0, f_max = 0, f_offset = 0, f_valueString = null, f_valueTotalDigits = 0], [], 'org.allbinary.game.ag.layer.hud.basic', class).

jmethod('JcNumberStringHud', s, jclinit, [],
    [nop,
        do(scall('JcBasicHud', jclinit, []))]).

    
jmethod('JcNumberStringHud', s, jnew, [l_prependString, l_max, l_location, l_direction, l_bufferZone, l_basicColor],
    [ret(alloc('JcNumberStringHud', jinit_JcNumberStringHud, [l_prependString, l_max, l_location, l_direction, l_bufferZone, l_basicColor], false))]).

jmethod('JcNumberStringHud', i, jinit_JcNumberStringHud, [l_prependString, l_max, l_location, l_direction, l_bufferZone, l_basicColor],
    [nop,
        do(nv(this, 'JcBasicHud', jinit_JcBasicHud, [l_location, l_direction, l_bufferZone, l_basicColor])),
        set(fld(this, f_prependString), l_prependString),
        set(fld(this, f_PREPEND_STRING), send(l_prependString, jm_toCharArray, [])),
        set(fld(this, f_valueString), idx(fld(scall('JcPrimitiveLongSingleton', jm_getInstance, []), f_NUMBER_CHAR_ARRAYS), 0)),
        set(fld(this, f_primitiveLongUtil), scall('JcPrimitiveLongUtil', jm_createPowerOfTen, [bin(i, add, l_max, 1)])),
        set(fld(this, f_max), l_max),
        set(fld(this, f_value), 0),
        if(eq(l_direction, 0), [
            throw(new('JcRuntimeException', [fld(scall('JcBasicHudFactory', jm_getInstance, []), f_DIRECTION_EXCEPTION)]))], [])]).

    
jmethod('JcNumberStringHud', i, jm_updateMeasurement, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcBasicHud', jm_updateMeasurement, [l_graphics]))], []),
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_offset), bin(i, add, send(l_font, jm_stringWidth, [fld(this, f_prependString)]), scall('JcMyFontProcessor', jm_defaultCharWidth, [l_font]))),
        do(sup(this, 'JcBasicHud', jm_updateMeasurement, [l_graphics]))]).

    
jmethod('JcNumberStringHud', i, jm_get, [],
    [nop,
        ret(fld(this, f_value))]).

    
jmethod('JcNumberStringHud', i, jm_add, [l_value],
    [nop,
        do(send(this, jm_set, [bin(i, add, fld(this, f_value), l_value)]))]).

    
jmethod('JcNumberStringHud', i, jm_set, [l_value],
    [nop,
        set(fld(this, f_value), l_value),
        if(cmp(gt, fld(this, f_value), fld(this, f_max)), [
            set(fld(this, f_value), 0)], []),
        set(fld(this, f_valueString), send(fld(this, f_primitiveLongUtil), jm_getCharArray, [fld(this, f_value)])),
        set(fld(this, f_valueTotalDigits), send(fld(this, f_primitiveLongUtil), jm_getCurrentTotalDigits, []))]).

    
jmethod('JcNumberStringHud', i, jm_reduce, [l_value],
    [nop,
        do(send(this, jm_set, [bin(i, sub, fld(this, f_value), l_value)]))]).

    
jmethod('JcNumberStringHud', i, jm_paint, [l_graphics],
    [nop,
        do(sup(this, 'JcBasicHud', jm_paintDX, [l_graphics, fld(this, f_PREPEND_STRING), 0, alen(fld(this, f_PREPEND_STRING)), fld(this, f_valueString), 0, fld(this, f_valueTotalDigits), fld(this, f_offset)]))]).

    
jmethod('JcNumberStringHud', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        local(l_charArray, fld(this, f_PREPEND_STRING)),
        local(l_len, alen(fld(this, f_PREPEND_STRING))),
        local(l_charArray2, fld(this, f_valueString)),
        local(l_len2, fld(this, f_valueTotalDigits)),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP, [l_graphics, send(this, jm_getBasicColorP, [])])),
        do(send(l_graphics, jm_drawChars, [l_charArray, 0, l_len, l_x, l_y, 0])),
        do(send(l_graphics, jm_drawChars, [l_charArray2, 0, l_len2, bin(i, sub, l_x, fld(this, f_offset)), l_y, 0]))]).

    
jmethod('JcNumberStringHud', i, jm_paintThreed, [l_graphics],
    [nop]).

