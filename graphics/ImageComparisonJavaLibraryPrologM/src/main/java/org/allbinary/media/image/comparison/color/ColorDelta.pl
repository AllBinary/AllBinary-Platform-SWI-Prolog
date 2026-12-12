% Generated Code Do Not Modify

jclass('JcColorDelta', 'JObject', ['JcCacheableInterface'], [f_rgb1 = 0, f_rgb2 = 0, f_key = null], [], 'org.allbinary.media.image.comparison.color', class).

jmethod('JcColorDelta', s, jclinit, [],
    [nop]).

    
jmethod('JcColorDelta', s, jnew, [l_rgb1, l_rgb2],
    [ret(alloc('JcColorDelta', jinit_JcColorDelta, [l_rgb1, l_rgb2], false))]).

jmethod('JcColorDelta', i, jinit_JcColorDelta, [l_rgb1, l_rgb2],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setRgb1, [l_rgb1])),
        do(send(this, jm_setRgb2, [l_rgb2])),
        set(fld(this, f_key), scall('JcColorDelta', jm_getKey, [l_rgb1, l_rgb2]))]).

    
jmethod('JcColorDelta', i, jm_getKey, [],
    [nop,
        ret(fld(this, f_key))]).

    
jmethod('JcColorDelta', s, jm_getKey, [l_rgb1, l_rgb2],
    [nop,
        ret(send(send(send(send(new('JcStringMaker', []), jm_append, [str(l_rgb1)]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_UNDERSCORE)]), jm_append, [str(l_rgb2)]), jm_toString, []))]).

    
jmethod('JcColorDelta', i, jm_getRgb1, [],
    [nop,
        ret(fld(this, f_rgb1))]).

    
jmethod('JcColorDelta', i, jm_setRgb1, [l_rgb1],
    [nop,
        set(fld(this, f_rgb1), l_rgb1)]).

    
jmethod('JcColorDelta', i, jm_getRgb2, [],
    [nop,
        ret(fld(this, f_rgb2))]).

    
jmethod('JcColorDelta', i, jm_setRgb2, [l_rgb2],
    [nop,
        set(fld(this, f_rgb2), l_rgb2)]).

    
jmethod('JcColorDelta', i, jm_toString, [],
    [nop,
        ret(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, ["ColorDelta: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [send(this, jm_getKey, [])])]), jm_append, [" RGB1: "]), jm_appendint, [send(this, jm_getRgb1, [])]), jm_append, [" RGB2: "]), jm_appendint, [send(this, jm_getRgb2, [])]), jm_toString, []))]).

