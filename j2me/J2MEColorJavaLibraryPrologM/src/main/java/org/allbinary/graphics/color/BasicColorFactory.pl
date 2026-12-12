% Generated Code Do Not Modify

jclass('JcBasicColorFactory', 'JObject', [], [f_NULL_COLOR = null, f_TAN = null, f_SKIN_PINK = null, f_RED = null, f_LIGHT_RED = null, f_DARK_GREEN = null, f_GREEN = null, f_LIGHT_GREEN = null, f_PURPLE = null, f_BLUE = null, f_LIGHT_BLUE = null, f_VERY_LIGHT_BLUE = null, f_PUCE = null, f_AQUA = null, f_YELLOW = null, f_PINK = null, f_BLACK = null, f_GREY = null, f_LIGHT_GREY = null, f_DARK_GREY = null, f_ORANGE = null, f_BROWN = null, f_WHITE = null, f_TRANSPARENT_COLOR = null, f_TRANSPARENT_GREY = null, f_TRANSPARENT_BLACK = null, f_TRANSPARENT_RED = null, f_CLEAR_COLOR = null, f_BORDER_COLOR = null], ['instance' = null], 'org.allbinary.graphics.color', class).

jmethod('JcBasicColorFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicColorFactory', 'instance'), new('JcBasicColorFactory', []))]).

jmethod('JcBasicColorFactory', s, jnew, [],
    [ret(alloc('JcBasicColorFactory', jinit_JcBasicColorFactory, [], false))]).

jmethod('JcBasicColorFactory', i, jinit_JcBasicColorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NULL_COLOR), send(this, jm_createInstanceARGB, [255, 255, 255, 255, "null color"])),
        set(fld(this, f_TAN), send(this, jm_createInstance, [0xE9D8B5])),
        set(fld(this, f_SKIN_PINK), send(this, jm_createInstance, [0xFDCECE])),
        set(fld(this, f_RED), send(this, jm_createInstanceAN, [fld(scall('JcBasicColorUtil', jm_getInstance, []), f_ALPHA), 0xFF0000, "red"])),
        set(fld(this, f_LIGHT_RED), send(this, jm_createInstanceAN, [fld(scall('JcBasicColorUtil', jm_getInstance, []), f_ALPHA), 0xFFA0A0, "light red"])),
        set(fld(this, f_DARK_GREEN), send(this, jm_createInstance, [0x00FF00])),
        set(fld(this, f_GREEN), send(this, jm_createInstanceAN, [fld(scall('JcBasicColorUtil', jm_getInstance, []), f_ALPHA), 0x00DD00, "green"])),
        set(fld(this, f_LIGHT_GREEN), send(this, jm_createInstance, [0x007700])),
        set(fld(this, f_PURPLE), send(this, jm_createInstanceAN, [fld(scall('JcBasicColorUtil', jm_getInstance, []), f_ALPHA), 0x400040, "purple"])),
        set(fld(this, f_BLUE), send(this, jm_createInstanceAN, [fld(scall('JcBasicColorUtil', jm_getInstance, []), f_ALPHA), 0x0000FF, "blue"])),
        set(fld(this, f_LIGHT_BLUE), send(this, jm_createInstance, [0x00AAFF])),
        set(fld(this, f_VERY_LIGHT_BLUE), send(this, jm_createInstance, [0x000033])),
        set(fld(this, f_PUCE), send(this, jm_createInstance, [0xFF00AA])),
        set(fld(this, f_AQUA), send(this, jm_createInstance, [0x00FFFF])),
        set(fld(this, f_YELLOW), send(this, jm_createInstanceAN, [fld(scall('JcBasicColorUtil', jm_getInstance, []), f_ALPHA), 0xFFFF00, "yellow"])),
        set(fld(this, f_PINK), send(this, jm_createInstance, [0xFF00FF])),
        set(fld(this, f_BLACK), send(this, jm_createInstanceAN, [fld(scall('JcBasicColorUtil', jm_getInstance, []), f_ALPHA), 0x000000, "black"])),
        set(fld(this, f_GREY), send(this, jm_createInstanceAN, [fld(scall('JcBasicColorUtil', jm_getInstance, []), f_ALPHA), 0xAAAAAA, "grey"])),
        set(fld(this, f_LIGHT_GREY), send(this, jm_createInstance, [0xC0C0C0])),
        set(fld(this, f_DARK_GREY), send(this, jm_createInstance, [0x404040])),
        set(fld(this, f_ORANGE), send(this, jm_createInstance, [0xE07718])),
        set(fld(this, f_BROWN), send(this, jm_createInstance, [0x956B00])),
        set(fld(this, f_WHITE), send(this, jm_createInstance, [0xFFFFFF])),
        set(fld(this, f_TRANSPARENT_COLOR), send(this, jm_createInstanceAN, [conv(i, 0x00000000), 0x000000, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        set(fld(this, f_TRANSPARENT_GREY), send(this, jm_createInstanceAN, [conv(i, 0x52000000), 0xECECEC, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        set(fld(this, f_TRANSPARENT_BLACK), send(this, jm_createInstanceAN, [conv(i, 0x52000000), 0x000000, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        set(fld(this, f_TRANSPARENT_RED), send(this, jm_createInstanceAN, [conv(i, 0x52000000), 0xFF0000, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        set(fld(this, f_CLEAR_COLOR), fld(this, f_BLACK)),
        set(fld(this, f_BORDER_COLOR), fld(this, f_WHITE))]).

    
jmethod('JcBasicColorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicColorFactory', 'instance'))]).

    
jmethod('JcBasicColorFactory', i, jm_createInstance, [l_value],
    [nop,
        ret(new('JcBasicColor', [fld(scall('JcBasicColorUtil', jm_getInstance, []), f_ALPHA), l_value, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcBasicColorFactory', i, jm_createInstanceA, [l_alphaValue, l_value],
    [nop,
        ret(new('JcBasicColor', [l_alphaValue, l_value, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcBasicColorFactory', i, jm_createInstanceAN, [l_alphaValue, l_value, l_name],
    [nop,
        ret(new('JcBasicColor', [l_alphaValue, l_value, l_name]))]).

    
jmethod('JcBasicColorFactory', i, jm_createInstanceARGB, [l_alphaValue, l_r, l_g, l_b, l_name],
    [nop,
        local(l_ALPHA_MASK, conv(i, 0xFF000000)),
        ret(new('JcBasicColor', [l_alphaValue, bin(i, add, bin(i, add, bin(i, add, bin(i, and, bin(i, shl, l_alphaValue, 24), l_ALPHA_MASK), bin(i, and, bin(i, shl, l_r, 16), conv(i, 0x00FF0000))), bin(i, and, bin(i, shl, l_g, 8), conv(i, 0x0000FF00))), bin(i, and, l_b, conv(i, 0x000000FF))), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

