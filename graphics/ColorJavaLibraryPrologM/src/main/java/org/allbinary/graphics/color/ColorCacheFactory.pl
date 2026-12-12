% Generated Code Do Not Modify

jclass('JcColorCacheFactory', 'JObject', [], [], ['cacheInterface' = null], 'org.allbinary.graphics.color', class).

jmethod('JcColorCacheFactory', s, jclinit, [],
    [nop,
        set(sf('JcColorCacheFactory', 'cacheInterface'), null),
        do(scall('JcColorCacheFactory', jclinitBlock1, []))]).

    
jmethod('JcColorCacheFactory', s, jclinitBlock1, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_STATIC_BLOCK, "Static Block"),
        try([
            do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_START), cls('JcColorCacheFactory'), l_STATIC_BLOCK])),
            set(sf('JcColorCacheFactory', 'cacheInterface'), scall('JcAutomaticCacheInterfaceFactory', jm_getInstance, [new('JcColorCacheableFactory', []), fld(scall('JcCacheTypeFactory', jm_getInstance, []), f_CACHE), fld(scall('JcCachePolicyFactory', jm_getInstance, []), f_THIRTY_MINUTES_TEN_THOUSAND_MAX)])),
            do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_END), cls('JcColorCacheFactory'), l_STATIC_BLOCK]))], [c(['JcException'], l_e, [
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), cls('JcColorCacheFactory'), l_STATIC_BLOCK, l_e]))])], none)]).

    
jmethod('JcColorCacheFactory', s, jnew, [],
    [ret(alloc('JcColorCacheFactory', jinit_JcColorCacheFactory, [], false))]).

jmethod('JcColorCacheFactory', i, jinit_JcColorCacheFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcColorCacheFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcColorCacheFactory', 'cacheInterface'))]).

