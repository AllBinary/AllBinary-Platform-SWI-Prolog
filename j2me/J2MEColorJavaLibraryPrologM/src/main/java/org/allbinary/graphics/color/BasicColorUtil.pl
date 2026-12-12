% Generated Code Do Not Modify

jclass('JcBasicColorUtil', 'JObject', [], [f_ZERO_ARRAY = null, f_ALPHA = 0, f_isAlpha = false, f_ffOpaque = false], ['instance' = null], 'org.allbinary.graphics.color', class).

jmethod('JcBasicColorUtil', s, jclinit, [],
    [nop,
        set(sf('JcBasicColorUtil', 'instance'), new('JcBasicColorUtil', []))]).

jmethod('JcBasicColorUtil', s, jnew, [],
    [ret(alloc('JcBasicColorUtil', jinit_JcBasicColorUtil, [], false))]).

jmethod('JcBasicColorUtil', i, jinit_JcBasicColorUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ZERO_ARRAY), newarr([0], null)),
        set(fld(this, f_ALPHA), conv(i, 0xFF000000)),
        set(fld(this, f_isAlpha), true),
        set(fld(this, f_ffOpaque), true)]).

    
jmethod('JcBasicColorUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicColorUtil', 'instance'))]).

    
jmethod('JcBasicColorUtil', i, jm_getRGB, [l_red, l_green, l_blue],
    [nop,
        local(l_value, 0),
        if(fld(this, f_isAlpha), [
            if(fld(this, f_ffOpaque), [
                set(l_value, fld(this, f_ALPHA))], [])], []),
        set(l_value, bin(i, or, bin(i, shl, l_red, 16), l_value)),
        set(l_value, bin(i, or, bin(i, shl, l_green, 8), l_value)),
        set(l_value, bin(i, or, l_blue, l_value)),
        ret(l_value)]).

    
jmethod('JcBasicColorUtil', i, jm_getARGB, [l_alphaValue, l_r, l_g, l_b],
    [nop,
        ret(bin(i, add, bin(i, add, bin(i, add, bin(i, and, bin(i, shl, l_alphaValue, 24), fld(this, f_ALPHA)), bin(i, and, bin(i, shl, l_r, 16), conv(i, 0x00FF0000))), bin(i, and, bin(i, shl, l_g, 8), conv(i, 0x0000FF00))), bin(i, and, l_b, conv(i, 0x000000FF))))]).

    
jmethod('JcBasicColorUtil', i, jm_get, [l_alphaValue, l_color],
    [nop,
        ret(bin(i, add, bin(i, and, bin(i, shl, l_alphaValue, 24), fld(this, f_ALPHA)), l_color))]).

    
jmethod('JcBasicColorUtil', i, jm_invert, [l_color],
    [nop,
        ret(bin(i, or, bin(i, sub, 0xFFFFFF, l_color), fld(this, f_ALPHA)))]).

