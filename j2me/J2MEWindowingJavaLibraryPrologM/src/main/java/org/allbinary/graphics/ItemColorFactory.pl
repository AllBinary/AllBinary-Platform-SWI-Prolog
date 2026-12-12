% Generated Code Do Not Modify

jclass('JcItemColorFactory', 'JObject', [], [f_INVERT_PAINT = 0, f_PAINT = 0, f_TEXT_FIELD_NO_FOCUS = 0], ['instance' = null], 'org.allbinary.graphics', class).

jmethod('JcItemColorFactory', s, jclinit, [],
    [nop,
        set(sf('JcItemColorFactory', 'instance'), new('JcItemColorFactory', []))]).

jmethod('JcItemColorFactory', s, jnew, [],
    [ret(alloc('JcItemColorFactory', jinit_JcItemColorFactory, [], false))]).

jmethod('JcItemColorFactory', i, jinit_JcItemColorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_INVERT_PAINT), conv(i, 0xFF000000)),
        set(fld(this, f_PAINT), conv(i, 0xFFE07718)),
        set(fld(this, f_TEXT_FIELD_NO_FOCUS), 0x7F7F7F)]).

    
jmethod('JcItemColorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcItemColorFactory', 'instance'))]).

