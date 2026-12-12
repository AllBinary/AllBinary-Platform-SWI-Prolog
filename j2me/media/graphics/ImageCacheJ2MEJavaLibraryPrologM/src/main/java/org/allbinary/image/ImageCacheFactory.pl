% Generated Code Do Not Modify

jclass('JcImageCacheFactory', 'JObject', [], [], ['IMAGE_CACHE' = null], 'org.allbinary.image', class).

jmethod('JcImageCacheFactory', s, jclinit, [],
    [nop,
        set(sf('JcImageCacheFactory', 'IMAGE_CACHE'), new('JcImageCache', []))]).

jmethod('JcImageCacheFactory', s, jnew, [],
    [ret(alloc('JcImageCacheFactory', jinit_JcImageCacheFactory, [], false))]).

jmethod('JcImageCacheFactory', i, jinit_JcImageCacheFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcImageCacheFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageCacheFactory', 'IMAGE_CACHE'))]).

    
jmethod('JcImageCacheFactory', s, jm_init, [],
    [nop]).

