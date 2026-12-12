% Generated Code Do Not Modify

jclass('JcConstrainedMotionRectangles', 'JcMotionRectangles', [], [f_logUtil = null, f_motionRectangleConstraintsInterface = null], ['NAME' = null], 'org.allbinary.media.image.comparison.motion', class).

jmethod('JcConstrainedMotionRectangles', s, jclinit, [],
    [nop,
        do(scall('JcMotionRectangles', jclinit, [])),
        set(sf('JcConstrainedMotionRectangles', 'NAME'), "constrainedMotionRectangles_")]).

    
jmethod('JcConstrainedMotionRectangles', s, jnew, [l_motionRectangleConstraintsInterface, l_motionRectangles],
    [ret(alloc('JcConstrainedMotionRectangles', jinit_JcConstrainedMotionRectangles, [l_motionRectangleConstraintsInterface, l_motionRectangles], false))]).

jmethod('JcConstrainedMotionRectangles', i, jinit_JcConstrainedMotionRectangles, [l_motionRectangleConstraintsInterface, l_motionRectangles],
    [nop,
        do(nv(this, 'JcMotionRectangles', jinit_JcMotionRectangles, [sf('JcConstrainedMotionRectangles', 'NAME'), send(l_motionRectangles, jm_getImageComparisonResult, [])])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setMotionRectangleConstraintsInterface, [l_motionRectangleConstraintsInterface]))]).

    
jmethod('JcConstrainedMotionRectangles', i, jm_applyMotionRectangleConstraints, [l_motionRectangles],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Start - Size Before: "), str(send(send(l_motionRectangles, jm_getVector, []), jm_size, []))), this, "applyMotionRectangleConstraints"])),
        local(l_bufferedImageArray, send(send(l_motionRectangles, jm_getImageComparisonResult, []), jm_getBufferedImages, [])),
        local(l_bufferedImage, idx(l_bufferedImageArray, 1)),
        local(l_vector, new('JcBasicArrayListD', [])),
        local(l_vector2, send(l_motionRectangles, jm_getVector, [])),
        local(l_size, send(l_vector2, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_motionRectangle, send(l_vector2, jm_get, [l_index])),
            local(l_rectangle, send(l_motionRectangle, jm_getRectangle, [])),
            local(l_isTooSmall, send(send(this, jm_getMotionRectangleConstraintsInterface, []), jm_isTooSmall, [l_rectangle])),
            if(l_isTooSmall, [
                continue], []),
            local(l_isAreaTooSmall, send(send(this, jm_getMotionRectangleConstraintsInterface, []), jm_isAreaTooSmall, [l_rectangle])),
            if(l_isAreaTooSmall, [
                continue], []),
            local(l_isTooBig, send(send(this, jm_getMotionRectangleConstraintsInterface, []), jm_isTooBig, [l_rectangle])),
            if(l_isTooBig, [
                continue], []),
            local(l_isValid, send(send(this, jm_getMotionRectangleConstraintsInterface, []), jm_isValid, [send(send(this, jm_getImageComparisonResult, []), jm_getFrameTwo, []), l_bufferedImage, send(l_motionRectangle, jm_getRectangle, [])])),
            if(not(l_isValid), [
                continue], []),
            if(and(and(and(not(l_isTooSmall), not(l_isAreaTooSmall)), not(l_isTooBig)), l_isValid), [
                do(send(l_vector, jm_add, [l_motionRectangle]))], [])]),
        do(send(this, jm_setVector, [l_vector]))]).

    
jmethod('JcConstrainedMotionRectangles', i, jm_getMotionRectangleConstraintsInterface, [],
    [nop,
        ret(fld(this, f_motionRectangleConstraintsInterface))]).

    
jmethod('JcConstrainedMotionRectangles', i, jm_setMotionRectangleConstraintsInterface, [l_motionRectangleConstraintsInterface],
    [nop,
        set(fld(this, f_motionRectangleConstraintsInterface), l_motionRectangleConstraintsInterface)]).

