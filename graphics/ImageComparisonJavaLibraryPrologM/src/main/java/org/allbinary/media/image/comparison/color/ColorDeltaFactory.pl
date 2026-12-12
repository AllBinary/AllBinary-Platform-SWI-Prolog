% Generated Code Do Not Modify

jclass('JcColorDeltaFactory', 'JObject', [], [f_logUtil = null], ['cacheInterface' = null], 'org.allbinary.media.image.comparison.color', class).

jmethod('JcColorDeltaFactory', s, jclinit, [],
    [nop,
        set(sf('JcColorDeltaFactory', 'cacheInterface'), null),
        do(scall('JcColorDeltaFactory', jclinitBlock1, []))]).

    
jmethod('JcColorDeltaFactory', s, jclinitBlock1, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_STATIC_BLOCK, "Static Block"),
        local(l_instance, "ColorDeltaFactory"),
        try([
            do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_START), l_instance, l_STATIC_BLOCK])),
            set(sf('JcColorDeltaFactory', 'cacheInterface'), scall('JcCacheInterfaceFactory', jm_getInstance, [fld(scall('JcCacheTypeFactory', jm_getInstance, []), f_CACHE), fld(scall('JcCachePolicyFactory', jm_getInstance, []), f_THIRTY_MINUTES_TEN_THOUSAND_MAX)])),
            do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_END), l_instance, l_STATIC_BLOCK]))], [c(['JcException'], l_e, [
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), l_instance, l_STATIC_BLOCK, l_e]))])], none)]).

    
jmethod('JcColorDeltaFactory', s, jnew, [],
    [ret(alloc('JcColorDeltaFactory', jinit_JcColorDeltaFactory, [], false))]).

jmethod('JcColorDeltaFactory', i, jinit_JcColorDeltaFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcColorDeltaFactory', s, jm_getInstance, [l_rgb1, l_rgb2],
    [nop,
        local(l_colorDelta, send(sf('JcColorDeltaFactory', 'cacheInterface'), jm_get, [scall('JcColorDelta', jm_getKey, [l_rgb1, l_rgb2])])),
        if(eq(l_colorDelta, null), [
            set(l_colorDelta, new('JcColorDelta', [l_rgb1, l_rgb2]))], []),
        ret(l_colorDelta)]).

