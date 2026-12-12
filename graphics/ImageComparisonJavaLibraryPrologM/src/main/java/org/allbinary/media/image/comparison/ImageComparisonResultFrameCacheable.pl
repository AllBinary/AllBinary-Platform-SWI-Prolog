% Generated Code Do Not Modify

jclass('JcImageComparisonResultFrameCacheable', 'JObject', ['JcCacheableInterface'], [f_frame = null, f_imageComparisonResult = null], [], 'org.allbinary.media.image.comparison', class).

jmethod('JcImageComparisonResultFrameCacheable', s, jclinit, [],
    [nop]).

    
jmethod('JcImageComparisonResultFrameCacheable', s, jnew, [l_imageComparisonResult, l_frame],
    [ret(alloc('JcImageComparisonResultFrameCacheable', jinit_JcImageComparisonResultFrameCacheable, [l_imageComparisonResult, l_frame], false))]).

jmethod('JcImageComparisonResultFrameCacheable', i, jinit_JcImageComparisonResultFrameCacheable, [l_imageComparisonResult, l_frame],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setImageComparisonResult, [l_imageComparisonResult])),
        set(fld(this, f_frame), l_frame)]).

    
jmethod('JcImageComparisonResultFrameCacheable', i, jm_getKey, [],
    [nop,
        ret(fld(this, f_frame))]).

    
jmethod('JcImageComparisonResultFrameCacheable', i, jm_getFrame, [],
    [nop,
        ret(fld(this, f_frame))]).

    
jmethod('JcImageComparisonResultFrameCacheable', i, jm_setFrame, [l_frame],
    [nop,
        set(fld(this, f_frame), l_frame)]).

    
jmethod('JcImageComparisonResultFrameCacheable', i, jm_getImageComparisonResult, [],
    [nop,
        ret(fld(this, f_imageComparisonResult))]).

    
jmethod('JcImageComparisonResultFrameCacheable', i, jm_setImageComparisonResult, [l_imageComparisonResult],
    [nop,
        set(fld(this, f_imageComparisonResult), l_imageComparisonResult)]).

    
jmethod('JcImageComparisonResultFrameCacheable', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getClass, []), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" Frame: "])),
        do(send(l_stringBuffer, jm_appendlong, [send(this, jm_getFrame, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

