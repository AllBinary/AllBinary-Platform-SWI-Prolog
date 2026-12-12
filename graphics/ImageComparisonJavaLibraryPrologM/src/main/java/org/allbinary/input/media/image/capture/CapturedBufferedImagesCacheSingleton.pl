% Generated Code Do Not Modify

jclass('JcCapturedBufferedImagesCacheSingleton', 'JObject', [], [f_logUtil = null], ['cacheInterface' = null], 'org.allbinary.input.media.image.capture', class).

jmethod('JcCapturedBufferedImagesCacheSingleton', s, jclinit, [],
    [nop,
        set(sf('JcCapturedBufferedImagesCacheSingleton', 'cacheInterface'), null),
        do(scall('JcCapturedBufferedImagesCacheSingleton', jclinitBlock1, []))]).

    
jmethod('JcCapturedBufferedImagesCacheSingleton', s, jnew, [],
    [ret(alloc('JcCapturedBufferedImagesCacheSingleton', jinit_JcCapturedBufferedImagesCacheSingleton, [], false))]).

jmethod('JcCapturedBufferedImagesCacheSingleton', i, jinit_JcCapturedBufferedImagesCacheSingleton, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCapturedBufferedImagesCacheSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCapturedBufferedImagesCacheSingleton', 'cacheInterface'))]).

    
jmethod('JcCapturedBufferedImagesCacheSingleton', s, jclinitBlock1, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_STATIC_BLOCK, "Static Block"),
        local(l_instance, "CapturedBufferedImagesCacheSingleton"),
        try([
            do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_START), l_instance, l_STATIC_BLOCK])),
            set(sf('JcCapturedBufferedImagesCacheSingleton', 'cacheInterface'), scall('JcCacheInterfaceFactory', jm_getInstance, [fld(scall('JcCacheTypeFactory', jm_getInstance, []), f_SET), fld(scall('JcCachePolicyFactory', jm_getInstance, []), f_ONE_MINUTE_FIVE_MAX)])),
            do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_END), l_instance, l_STATIC_BLOCK]))], [c(['JcException'], l_e, [
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), l_instance, l_STATIC_BLOCK, l_e]))])], none)]).

