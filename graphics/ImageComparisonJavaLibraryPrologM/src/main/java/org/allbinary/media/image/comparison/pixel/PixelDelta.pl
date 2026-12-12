% Generated Code Do Not Modify

jclass('JcPixelDelta', 'JObject', ['JcCacheableInterface'], [f_point = null, f_colorDelta = null, f_key = null], [], 'org.allbinary.media.image.comparison.pixel', class).

jmethod('JcPixelDelta', s, jclinit, [],
    [nop]).

    
jmethod('JcPixelDelta', s, jnew, [l_point, l_colorDelta],
    [ret(alloc('JcPixelDelta', jinit_JcPixelDelta, [l_point, l_colorDelta], false))]).

jmethod('JcPixelDelta', i, jinit_JcPixelDelta, [l_point, l_colorDelta],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setPoint, [l_point])),
        do(send(this, jm_setColorDelta, [l_colorDelta])),
        set(fld(this, f_key), scall('JcPixelDelta', jm_getKey, [send(this, jm_getPoint, []), send(this, jm_getColorDelta, [])]))]).

    
jmethod('JcPixelDelta', i, jm_getKey, [],
    [nop,
        ret(fld(this, f_key))]).

    
jmethod('JcPixelDelta', s, jm_getKey, [l_point, l_colorDelta],
    [nop,
        ret(send(send(send(send(new('JcStringMaker', []), jm_appendint, [send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [l_point])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_UNDERSCORE)]), jm_append, [send(send(l_colorDelta, jm_getKey, []), jm_toString, [])]), jm_toString, []))]).

    
jmethod('JcPixelDelta', i, jm_getPoint, [],
    [nop,
        ret(fld(this, f_point))]).

    
jmethod('JcPixelDelta', i, jm_setPoint, [l_point],
    [nop,
        set(fld(this, f_point), l_point)]).

    
jmethod('JcPixelDelta', i, jm_getColorDelta, [],
    [nop,
        ret(fld(this, f_colorDelta))]).

    
jmethod('JcPixelDelta', i, jm_setColorDelta, [l_colorDelta],
    [nop,
        set(fld(this, f_colorDelta), l_colorDelta)]).

    
jmethod('JcPixelDelta', i, jm_toString, [],
    [nop,
        ret(send(send(send(send(send(new('JcStringMaker', []), jm_append, ["PixelDelta: Point: "]), jm_append, [send(fld(this, f_point), jm_toString, [])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [send(fld(this, f_colorDelta), jm_toString, [])]), jm_toString, []))]).

