% Generated Code Do Not Modify

jclass('JcBufferedImageCacheable', 'JObject', ['JcCacheableInterface'], [f_key = null, f_bufferedImage = null], [], 'org.allbinary.media.image.cache', class).

jmethod('JcBufferedImageCacheable', s, jclinit, [],
    [nop]).

    
jmethod('JcBufferedImageCacheable', s, jnew, [l_key],
    [ret(alloc('JcBufferedImageCacheable', jinit_JcBufferedImageCacheable, [l_key], false))]).

jmethod('JcBufferedImageCacheable', i, jinit_JcBufferedImageCacheable, [l_key],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_key), l_key),
        do(send(this, jm_setBufferedImage, [new('JcBufferedImage', [send(l_key, jm_getWidth, []), send(l_key, jm_getHeight, []), send(l_key, jm_getType, [])])]))]).

    
jmethod('JcBufferedImageCacheable', i, jm_getKey, [],
    [nop,
        ret(fld(this, f_key))]).

    
jmethod('JcBufferedImageCacheable', i, jm_getBufferedImage, [],
    [nop,
        ret(fld(this, f_bufferedImage))]).

    
jmethod('JcBufferedImageCacheable', i, jm_setBufferedImage, [l_bufferedImage],
    [nop,
        set(fld(this, f_bufferedImage), l_bufferedImage)]).

    
jmethod('JcBufferedImageCacheable', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getClass, []), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" "])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getKey, []), jm_toString, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

