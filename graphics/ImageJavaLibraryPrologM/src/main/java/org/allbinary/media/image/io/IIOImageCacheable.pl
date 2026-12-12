% Generated Code Do Not Modify

jclass('JcIIOImageCacheable', 'JObject', ['JcCacheableInterface'], [f_key = null, f_iioImage = null], [], 'org.allbinary.media.image.io', class).

jmethod('JcIIOImageCacheable', s, jclinit, [],
    [nop]).

    
jmethod('JcIIOImageCacheable', s, jnew, [l_key],
    [ret(alloc('JcIIOImageCacheable', jinit_JcIIOImageCacheable, [l_key], false))]).

jmethod('JcIIOImageCacheable', i, jinit_JcIIOImageCacheable, [l_key],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_key), l_key)]).

    
jmethod('JcIIOImageCacheable', i, jm_getKey, [],
    [nop,
        ret(fld(this, f_key))]).

    
jmethod('JcIIOImageCacheable', i, jm_setBufferedImage, [l_bufferedImage],
    [nop,
        do(send(this, jm_setIioImage, [new('JcIIOImage', [l_bufferedImage, null, null])]))]).

    
jmethod('JcIIOImageCacheable', i, jm_getIioImage, [],
    [nop,
        ret(fld(this, f_iioImage))]).

    
jmethod('JcIIOImageCacheable', i, jm_setIioImage, [l_iioImage],
    [nop,
        set(fld(this, f_iioImage), l_iioImage)]).

    
jmethod('JcIIOImageCacheable', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getClass, []), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" Reusable IIOImage"])),
        ret(send(l_stringBuffer, jm_toString, []))]).

