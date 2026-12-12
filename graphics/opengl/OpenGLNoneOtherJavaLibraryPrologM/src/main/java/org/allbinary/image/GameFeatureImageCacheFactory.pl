% Generated Code Do Not Modify

jclass('JcGameFeatureImageCacheFactory', 'JObject', [], [], [], 'org.allbinary.image', class).

jmethod('JcGameFeatureImageCacheFactory', s, jclinit, [],
    [nop]).

jmethod('JcGameFeatureImageCacheFactory', s, jnew, [],
    [ret(alloc('JcGameFeatureImageCacheFactory', jinit_JcGameFeatureImageCacheFactory, [], false))]).

jmethod('JcGameFeatureImageCacheFactory', i, jinit_JcGameFeatureImageCacheFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGameFeatureImageCacheFactory', s, jm_getInstance, [],
    [nop,
        ret(scall('JcImageCacheFactory', jm_getInstance, []))]).

    
jmethod('JcGameFeatureImageCacheFactory', s, jm_init, [],
    [nop,
        do(scall('JcImageCacheFactory', jm_init, []))]).

    
jmethod('JcGameFeatureImageCacheFactory', s, jm_releaseAll, [],
    [nop,
        do(send(scall('JcImageCacheFactory', jm_getInstance, []), jm_releaseAll, []))]).

