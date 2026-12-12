% Generated Code Do Not Modify

jclass('JcIIOImageCacheableFactory', 'JObject', ['JcCacheableInterfaceFactoryInterface'], [], [], 'org.allbinary.media.image.io', class).

jmethod('JcIIOImageCacheableFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcIIOImageCacheableFactory', s, jnew, [],
    [ret(alloc('JcIIOImageCacheableFactory', jinit_JcIIOImageCacheableFactory, [], false))]).

jmethod('JcIIOImageCacheableFactory', i, jinit_JcIIOImageCacheableFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcIIOImageCacheableFactory', i, jm_getInstance, [l_key],
    [nop,
        ret(new('JcIIOImageCacheable', [l_key]))]).

