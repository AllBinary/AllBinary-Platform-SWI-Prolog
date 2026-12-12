% Generated Code Do Not Modify

jclass('JcBufferedImageCacheableFactory', 'JObject', ['JcCacheableInterfaceFactoryInterface'], [], [], 'org.allbinary.media.image.cache', class).

jmethod('JcBufferedImageCacheableFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcBufferedImageCacheableFactory', s, jnew, [],
    [ret(alloc('JcBufferedImageCacheableFactory', jinit_JcBufferedImageCacheableFactory, [], false))]).

jmethod('JcBufferedImageCacheableFactory', i, jinit_JcBufferedImageCacheableFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBufferedImageCacheableFactory', i, jm_getInstance, [l_key],
    [nop,
        ret(new('JcBufferedImageCacheable', [l_key]))]).

