% Generated Code Do Not Modify

jclass('JcMotionRectanglesResultsFrameCacheable', 'JObject', ['JcCacheableInterface'], [f_motionRectangles = null, f_frame = null], [], 'org.allbinary.media.image.comparison.motion', class).

jmethod('JcMotionRectanglesResultsFrameCacheable', s, jclinit, [],
    [nop]).

    
jmethod('JcMotionRectanglesResultsFrameCacheable', s, jnew, [l_motionRectangles, l_frame],
    [ret(alloc('JcMotionRectanglesResultsFrameCacheable', jinit_JcMotionRectanglesResultsFrameCacheable, [l_motionRectangles, l_frame], false))]).

jmethod('JcMotionRectanglesResultsFrameCacheable', i, jinit_JcMotionRectanglesResultsFrameCacheable, [l_motionRectangles, l_frame],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_frame), l_frame),
        do(send(this, jm_setMotionRectangles, [l_motionRectangles]))]).

    
jmethod('JcMotionRectanglesResultsFrameCacheable', i, jm_getKey, [],
    [nop,
        ret(fld(this, f_frame))]).

    
jmethod('JcMotionRectanglesResultsFrameCacheable', i, jm_getMotionRectangles, [],
    [nop,
        ret(fld(this, f_motionRectangles))]).

    
jmethod('JcMotionRectanglesResultsFrameCacheable', i, jm_setMotionRectangles, [l_motionRectangles],
    [nop,
        set(fld(this, f_motionRectangles), l_motionRectangles)]).

    
jmethod('JcMotionRectanglesResultsFrameCacheable', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getClass, []), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" Frame: "])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getKey, []), jm_toString, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

