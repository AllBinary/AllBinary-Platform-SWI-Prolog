% Generated Code Do Not Modify

jclass('JcConstrainedMotionRectanglesResultsCacheSingleton', 'JObject', [], [f_logUtil = null], ['cacheInterface' = null], 'org.allbinary.media.image.comparison.motion', class).

jmethod('JcConstrainedMotionRectanglesResultsCacheSingleton', s, jclinit, [],
    [nop,
        set(sf('JcConstrainedMotionRectanglesResultsCacheSingleton', 'cacheInterface'), null),
        do(scall('JcConstrainedMotionRectanglesResultsCacheSingleton', jclinitBlock1, []))]).

    
jmethod('JcConstrainedMotionRectanglesResultsCacheSingleton', s, jclinitBlock1, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_STATIC_BLOCK, "Static Block"),
        local(l_instance, "MotionRectanglesResultsCacheSingleton"),
        try([
            do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_START), l_instance, l_STATIC_BLOCK])),
            set(sf('JcConstrainedMotionRectanglesResultsCacheSingleton', 'cacheInterface'), scall('JcCacheInterfaceFactory', jm_getInstance, [fld(scall('JcCacheTypeFactory', jm_getInstance, []), f_CACHE), fld(scall('JcCachePolicyFactory', jm_getInstance, []), f_ONE_MINUTE_FIVE_MAX)])),
            do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_END), l_instance, l_STATIC_BLOCK]))], [c(['JcException'], l_e, [
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), l_instance, l_STATIC_BLOCK, l_e]))])], none)]).

    
jmethod('JcConstrainedMotionRectanglesResultsCacheSingleton', s, jnew, [],
    [ret(alloc('JcConstrainedMotionRectanglesResultsCacheSingleton', jinit_JcConstrainedMotionRectanglesResultsCacheSingleton, [], false))]).

jmethod('JcConstrainedMotionRectanglesResultsCacheSingleton', i, jinit_JcConstrainedMotionRectanglesResultsCacheSingleton, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcConstrainedMotionRectanglesResultsCacheSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcConstrainedMotionRectanglesResultsCacheSingleton', 'cacheInterface'))]).

