% Generated Code Do Not Modify

jclass('JcBufferedImageFrameCacheable', 'JObject', ['JcCacheableInterface'], [f_frame = null, f_bufferedImage = null], [], 'org.allbinary.media.image.cache', class).

jmethod('JcBufferedImageFrameCacheable', s, jclinit, [],
    [nop]).

    
jmethod('JcBufferedImageFrameCacheable', s, jnew, [l_bufferedImage, l_frame],
    [ret(alloc('JcBufferedImageFrameCacheable', jinit_JcBufferedImageFrameCacheable, [l_bufferedImage, l_frame], false))]).

jmethod('JcBufferedImageFrameCacheable', i, jinit_JcBufferedImageFrameCacheable, [l_bufferedImage, l_frame],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_frame), l_frame),
        do(send(this, jm_setBufferedImage, [l_bufferedImage]))]).

    
jmethod('JcBufferedImageFrameCacheable', i, jm_getKey, [],
    [nop,
        ret(fld(this, f_frame))]).

    
jmethod('JcBufferedImageFrameCacheable', i, jm_getBufferedImage, [],
    [nop,
        ret(fld(this, f_bufferedImage))]).

    
jmethod('JcBufferedImageFrameCacheable', i, jm_setBufferedImage, [l_bufferedImage],
    [nop,
        set(fld(this, f_bufferedImage), l_bufferedImage)]).

    
jmethod('JcBufferedImageFrameCacheable', i, jm_getFrame, [],
    [nop,
        ret(fld(this, f_frame))]).

    
jmethod('JcBufferedImageFrameCacheable', i, jm_setFrame, [l_frame],
    [nop,
        set(fld(this, f_frame), l_frame)]).

    
jmethod('JcBufferedImageFrameCacheable', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getClass, []), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" Frame: "])),
        do(send(l_stringBuffer, jm_appendlong, [send(this, jm_getFrame, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

