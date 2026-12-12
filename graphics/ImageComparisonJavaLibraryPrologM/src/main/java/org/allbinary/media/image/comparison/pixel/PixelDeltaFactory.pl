% Generated Code Do Not Modify

jclass('JcPixelDeltaFactory', 'JObject', [], [f_logUtil = null], ['cacheInterface' = null], 'org.allbinary.media.image.comparison.pixel', class).

jmethod('JcPixelDeltaFactory', s, jclinit, [],
    [nop,
        set(sf('JcPixelDeltaFactory', 'cacheInterface'), null),
        do(scall('JcPixelDeltaFactory', jclinitBlock1, []))]).

    
jmethod('JcPixelDeltaFactory', s, jclinitBlock1, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_STATIC_BLOCK, "Static Block"),
        local(l_instance, "PixelDeltaFactory"),
        try([
            do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_START), l_instance, l_STATIC_BLOCK])),
            set(sf('JcPixelDeltaFactory', 'cacheInterface'), scall('JcCacheInterfaceFactory', jm_getInstance, [fld(scall('JcCacheTypeFactory', jm_getInstance, []), f_CACHE), fld(scall('JcCachePolicyFactory', jm_getInstance, []), f_THIRTY_MINUTES_TEN_THOUSAND_MAX)])),
            do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_END), l_instance, l_STATIC_BLOCK]))], [c(['JcException'], l_e, [
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), l_instance, l_STATIC_BLOCK, l_e]))])], none)]).

    
jmethod('JcPixelDeltaFactory', s, jnew, [],
    [ret(alloc('JcPixelDeltaFactory', jinit_JcPixelDeltaFactory, [], false))]).

jmethod('JcPixelDeltaFactory', i, jinit_JcPixelDeltaFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcPixelDeltaFactory', s, jm_getInstance, [l_x, l_y, l_rgb1, l_rgb2],
    [nop,
        local(l_point, send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [l_x, l_y])),
        local(l_colorDelta, scall('JcColorDeltaFactory', jm_getInstance, [l_rgb1, l_rgb2])),
        local(l_pixelDelta, send(sf('JcPixelDeltaFactory', 'cacheInterface'), jm_get, [scall('JcPixelDelta', jm_getKey, [l_point, l_colorDelta])])),
        if(eq(l_pixelDelta, null), [
            set(l_pixelDelta, new('JcPixelDelta', [l_point, l_colorDelta]))], []),
        ret(l_pixelDelta)]).

