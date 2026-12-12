% Generated Code Do Not Modify

jclass('JcBasicColor', 'JObject', [], [f_name = null, f_value = 0, f_redComponent = 0.0, f_greenComponent = 0.0, f_blueComponent = 0.0, f_alphaComponent = 0.0, f_red = 0, f_green = 0, f_blue = 0, f_alpha = 0], [], 'org.allbinary.graphics.color', class).

jmethod('JcBasicColor', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicColor', s, jnew, [l_alphaValue, l_value, l_name],
    [ret(alloc('JcBasicColor', jinit_JcBasicColor, [l_alphaValue, l_value, l_name], false))]).

jmethod('JcBasicColor', i, jinit_JcBasicColor, [l_alphaValue, l_value, l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name),
        local(l_tempValue, 0),
        local(l_basicColorUtil, scall('JcBasicColorUtil', jm_getInstance, [])),
        if(fld(l_basicColorUtil, f_isAlpha), [
            if(fld(l_basicColorUtil, f_ffOpaque), [
                set(l_tempValue, bin(i, or, l_alphaValue, l_value))], [
                set(l_tempValue, bin(i, or, conv(i, 0x00000000), l_value))])], [
            set(l_tempValue, l_value)]),
        local(l_alphaInt, bin(i, and, bin(i, shr, l_tempValue, 24), 255)),
        set(fld(this, f_alpha), conv(s, l_alphaInt)),
        set(fld(this, f_alphaComponent), bin(d, div, conv(d, l_alphaInt), 255.0)),
        local(l_redInt, bin(i, and, bin(i, shr, l_tempValue, 16), 255)),
        set(fld(this, f_red), conv(s, l_redInt)),
        set(fld(this, f_redComponent), bin(d, div, conv(d, l_redInt), 255.0)),
        local(l_greenInt, bin(i, and, bin(i, shr, l_tempValue, 8), 255)),
        set(fld(this, f_green), conv(s, l_greenInt)),
        set(fld(this, f_greenComponent), bin(d, div, conv(d, l_greenInt), 255.0)),
        local(l_blueInt, bin(i, and, l_tempValue, 255)),
        set(fld(this, f_blue), conv(s, l_blueInt)),
        set(fld(this, f_blueComponent), bin(d, div, conv(d, l_blueInt), 255.0)),
        set(fld(this, f_value), l_tempValue)]).

    
jmethod('JcBasicColor', i, jm_intValue, [],
    [nop,
        ret(fld(this, f_value))]).

    
jmethod('JcBasicColor', i, jm_toInt, [],
    [nop,
        ret(fld(this, f_value))]).

    
jmethod('JcBasicColor', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["BasicColor: "])),
        do(send(l_stringBuffer, jm_append, ["Alpha: "])),
        do(send(l_stringBuffer, jm_appendshort, [fld(this, f_alpha)])),
        do(send(l_stringBuffer, jm_append, [" Red: "])),
        do(send(l_stringBuffer, jm_appendshort, [fld(this, f_red)])),
        do(send(l_stringBuffer, jm_append, [" Green: "])),
        do(send(l_stringBuffer, jm_appendshort, [fld(this, f_green)])),
        do(send(l_stringBuffer, jm_append, [" Blue: "])),
        do(send(l_stringBuffer, jm_appendshort, [fld(this, f_blue)])),
        do(send(l_stringBuffer, jm_append, [" Value: "])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_value)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcBasicColor', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcBasicColor', i, jm_getRedComponent, [],
    [nop,
        ret(fld(this, f_redComponent))]).

    
jmethod('JcBasicColor', i, jm_getGreenComponent, [],
    [nop,
        ret(fld(this, f_greenComponent))]).

    
jmethod('JcBasicColor', i, jm_getBlueComponent, [],
    [nop,
        ret(fld(this, f_blueComponent))]).

    
jmethod('JcBasicColor', i, jm_getAlphaComponent, [],
    [nop,
        ret(fld(this, f_alphaComponent))]).

