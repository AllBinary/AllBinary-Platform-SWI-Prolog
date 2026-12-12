% Generated Code Do Not Modify

jclass('JcKeyValueDrawCharArray', 'JObject', ['JcUpdateMyFontInterface'], [f_myFontProcessor = null, f_LABEL = null, f_labelX = 0, f_valueX = 0, f_value = null, f_len = 0], [], 'org.allbinary.graphics.draw', class).

jmethod('JcKeyValueDrawCharArray', s, jclinit, [],
    [nop]).

    
jmethod('JcKeyValueDrawCharArray', s, jnew, [l_label, l_x],
    [ret(alloc('JcKeyValueDrawCharArray', jinit_JcKeyValueDrawCharArray, [l_label, l_x], false))]).

jmethod('JcKeyValueDrawCharArray', i, jinit_JcKeyValueDrawCharArray, [l_label, l_x],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_value), send(scall('JcCharArrayFactory', jm_getInstance, []), jm_getZeroCharArray, [])),
        set(fld(this, f_LABEL), l_label),
        set(fld(this, f_labelX), l_x)]).

    
jmethod('JcKeyValueDrawCharArray', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_labelWidth, bin(i, sub, send(send(l_graphics, jm_getFont, []), jm_stringWidth, [fld(this, f_LABEL)]), send(fld(this, f_LABEL), jm_length, []))),
        set(fld(this, f_valueX), bin(i, add, l_labelWidth, fld(this, f_labelX))),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcKeyValueDrawCharArray', i, jm_paint, [l_graphics, l_y],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(l_graphics, jm_drawString, [fld(this, f_LABEL), fld(this, f_labelX), l_y, 0])),
        do(send(l_graphics, jm_drawChars, [fld(this, f_value), 0, fld(this, f_len), fld(this, f_valueX), l_y, 0]))]).

    
jmethod('JcKeyValueDrawCharArray', i, jm_update, [l_value, l_len],
    [nop,
        set(fld(this, f_value), l_value),
        set(fld(this, f_len), l_len)]).

