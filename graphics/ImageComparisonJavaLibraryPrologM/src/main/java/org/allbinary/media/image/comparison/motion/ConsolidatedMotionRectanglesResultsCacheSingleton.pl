% Generated Code Do Not Modify

jclass('JcConsolidatedMotionRectanglesResultsCacheSingleton', 'JObject', [], [f_logUtil = null], ['cacheInterface' = null], 'org.allbinary.media.image.comparison.motion', class).

jmethod('JcConsolidatedMotionRectanglesResultsCacheSingleton', s, jclinit, [],
    [nop,
        set(sf('JcConsolidatedMotionRectanglesResultsCacheSingleton', 'cacheInterface'), null),
        do(scall('JcConsolidatedMotionRectanglesResultsCacheSingleton', jclinitBlock1, []))]).

    
jmethod('JcConsolidatedMotionRectanglesResultsCacheSingleton', s, jclinitBlock1, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_STATIC_BLOCK, "Static Block"),
        local(l_instance, "MotionRectanglesResultsCacheSingleton"),
        try([
            do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_START), l_instance, l_STATIC_BLOCK])),
            set(sf('JcConsolidatedMotionRectanglesResultsCacheSingleton', 'cacheInterface'), scall('JcCacheInterfaceFactory', jm_getInstance, [fld(scall('JcCacheTypeFactory', jm_getInstance, []), f_CACHE), fld(scall('JcCachePolicyFactory', jm_getInstance, []), f_ONE_MINUTE_FIVE_MAX)])),
            do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_END), l_instance, l_STATIC_BLOCK]))], [c(['JcException'], l_e, [
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), l_instance, l_STATIC_BLOCK, l_e]))])], none)]).

    
jmethod('JcConsolidatedMotionRectanglesResultsCacheSingleton', s, jnew, [],
    [ret(alloc('JcConsolidatedMotionRectanglesResultsCacheSingleton', jinit_JcConsolidatedMotionRectanglesResultsCacheSingleton, [], false))]).

jmethod('JcConsolidatedMotionRectanglesResultsCacheSingleton', i, jinit_JcConsolidatedMotionRectanglesResultsCacheSingleton, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcConsolidatedMotionRectanglesResultsCacheSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcConsolidatedMotionRectanglesResultsCacheSingleton', 'cacheInterface'))]).

