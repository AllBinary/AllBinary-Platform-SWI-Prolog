% Generated Code Do Not Modify

jclass('JcColorCacheableFactory', 'JObject', ['JcCacheableInterfaceFactoryInterface'], [], [], 'org.allbinary.graphics.color', class).

jmethod('JcColorCacheableFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcColorCacheableFactory', s, jnew, [],
    [ret(alloc('JcColorCacheableFactory', jinit_JcColorCacheableFactory, [], false))]).

jmethod('JcColorCacheableFactory', i, jinit_JcColorCacheableFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcColorCacheableFactory', i, jm_getInstance, [l_key],
    [nop,
        ret(new('JcColorCacheable', [l_key]))]).

