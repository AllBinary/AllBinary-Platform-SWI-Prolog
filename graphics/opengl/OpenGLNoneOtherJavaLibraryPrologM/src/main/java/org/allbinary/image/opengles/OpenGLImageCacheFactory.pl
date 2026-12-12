% Generated Code Do Not Modify

jclass('JcOpenGLImageCacheFactory', 'JObject', [], [], ['IMAGE_CACHE' = null], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLImageCacheFactory', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLImageCacheFactory', 'IMAGE_CACHE'), sf('JcImageCache', 'NULL_IMAGE_CACHE'))]).

jmethod('JcOpenGLImageCacheFactory', s, jnew, [],
    [ret(alloc('JcOpenGLImageCacheFactory', jinit_JcOpenGLImageCacheFactory, [], false))]).

jmethod('JcOpenGLImageCacheFactory', i, jinit_JcOpenGLImageCacheFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOpenGLImageCacheFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLImageCacheFactory', 'IMAGE_CACHE'))]).

    
jmethod('JcOpenGLImageCacheFactory', s, jm_init, [],
    [nop,
        if(eq(sf('JcOpenGLImageCacheFactory', 'IMAGE_CACHE'), null), [], [])]).

