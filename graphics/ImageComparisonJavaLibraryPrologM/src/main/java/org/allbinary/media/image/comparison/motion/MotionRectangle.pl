% Generated Code Do Not Modify

jclass('JcMotionRectangle', 'JObject', ['JcCloneable'], [f_rectangle = null, f_pixelDeltaVector = null], [], 'org.allbinary.media.image.comparison.motion', class).

jmethod('JcMotionRectangle', s, jclinit, [],
    [nop]).

    
jmethod('JcMotionRectangle', s, jnew, [l_rectangle],
    [ret(alloc('JcMotionRectangle', jinit_JcMotionRectangle, [l_rectangle], false))]).

jmethod('JcMotionRectangle', i, jinit_JcMotionRectangle, [l_rectangle],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setRectangle, [l_rectangle])),
        do(send(this, jm_setPixelDeltaVector, [new('JcBasicArrayListD', [])]))]).

    
jmethod('JcMotionRectangle', i, jm_getRectangle, [],
    [nop,
        ret(fld(this, f_rectangle))]).

    
jmethod('JcMotionRectangle', i, jm_setRectangle, [l_rectangle],
    [nop,
        set(fld(this, f_rectangle), l_rectangle)]).

    
jmethod('JcMotionRectangle', i, jm_getPixelDeltaVector, [],
    [nop,
        ret(fld(this, f_pixelDeltaVector))]).

    
jmethod('JcMotionRectangle', i, jm_setPixelDeltaVector, [l_pixelDeltaVector],
    [nop,
        set(fld(this, f_pixelDeltaVector), l_pixelDeltaVector)]).

    
jmethod('JcMotionRectangle', i, jm_clone, [],
    [nop,
        local(l_motionRectangle, new('JcMotionRectangle', [send(send(this, jm_getRectangle, []), jm_clone, [])])),
        do(send(l_motionRectangle, jm_setPixelDeltaVector, [send(send(this, jm_getPixelDeltaVector, []), jm_clone, [])])),
        ret(l_motionRectangle)]).

