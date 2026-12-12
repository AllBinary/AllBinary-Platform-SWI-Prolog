% Generated Code Do Not Modify

jclass('JcBufferedImagePoolSingleton', 'JObject', [], [], ['poolInterface' = null], 'org.allbinary.media.image.cache', class).

jmethod('JcBufferedImagePoolSingleton', s, jclinit, [],
    [nop,
        set(sf('JcBufferedImagePoolSingleton', 'poolInterface'), null),
        do(scall('JcBufferedImagePoolSingleton', jclinitBlock1, []))]).

    
jmethod('JcBufferedImagePoolSingleton', s, jclinitBlock1, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_STATIC_BLOCK, "Static Block"),
        local(l_instance, "BufferedImagePoolSingleton"),
        try([
            do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_START), l_instance, l_STATIC_BLOCK])),
            set(sf('JcBufferedImagePoolSingleton', 'poolInterface'), scall('JcPoolInterfaceFactory', jm_getInstance, [new('JcBufferedImageCacheableFactory', []), fld(scall('JcPoolTypeFactory', jm_getInstance, []), f_VECTOR_POOL), fld(scall('JcCachePolicyFactory', jm_getInstance, []), f_MAX_TIME_THOUSAND_MAX)])),
            do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_END), l_instance, l_STATIC_BLOCK]))], [c(['JcException'], l_e, [
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), l_instance, l_STATIC_BLOCK, l_e]))])], none)]).

    
jmethod('JcBufferedImagePoolSingleton', s, jnew, [],
    [ret(alloc('JcBufferedImagePoolSingleton', jinit_JcBufferedImagePoolSingleton, [], false))]).

jmethod('JcBufferedImagePoolSingleton', i, jinit_JcBufferedImagePoolSingleton, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBufferedImagePoolSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBufferedImagePoolSingleton', 'poolInterface'))]).

