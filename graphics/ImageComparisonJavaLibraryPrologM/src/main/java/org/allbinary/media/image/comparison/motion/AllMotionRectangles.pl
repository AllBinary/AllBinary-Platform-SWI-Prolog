% Generated Code Do Not Modify

jclass('JcAllMotionRectangles', 'JcMotionRectangles', [], [], ['NAME' = null], 'org.allbinary.media.image.comparison.motion', class).

jmethod('JcAllMotionRectangles', s, jclinit, [],
    [nop,
        do(scall('JcMotionRectangles', jclinit, [])),
        set(sf('JcAllMotionRectangles', 'NAME'), "allMotionRectangles_")]).

    
jmethod('JcAllMotionRectangles', s, jnew, [l_imageComparisonResult],
    [ret(alloc('JcAllMotionRectangles', jinit_JcAllMotionRectangles, [l_imageComparisonResult], false))]).

jmethod('JcAllMotionRectangles', i, jinit_JcAllMotionRectangles, [l_imageComparisonResult],
    [nop,
        do(nv(this, 'JcMotionRectangles', jinit_JcMotionRectangles, [sf('JcAllMotionRectangles', 'NAME'), l_imageComparisonResult])),
        do(send(this, jm_createMotionRectangles, [l_imageComparisonResult]))]).

    
jmethod('JcAllMotionRectangles', i, jm_createMotionRectangles, [l_imageComparisonInfo],
    [nop,
        local(l_vector, send(l_imageComparisonInfo, jm_getNonMatchingPixelVector, [])),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_pixelDelta, send(l_vector, jm_get, [l_index])),
            do(send(this, jm_addPixelDeltaToAMotionRectangle, [l_pixelDelta]))])]).

    
jmethod('JcAllMotionRectangles', i, jm_addPixelDeltaToExistingMotionRectangle, [l_pixelDelta],
    [nop,
        local(l_vector, send(this, jm_getVector, [])),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_motionRectangle, send(l_vector, jm_get, [l_index])),
            if(send(this, jm_shouldPixelDeltaPartOfMotionRectangle, [l_motionRectangle, l_pixelDelta]), [
                local(l_newWidth, bin(i, sub, send(send(l_pixelDelta, jm_getPoint, []), jm_getX, []), fld(send(l_motionRectangle, jm_getRectangle, []), f_x))),
                local(l_newHeight, bin(i, sub, send(send(l_pixelDelta, jm_getPoint, []), jm_getY, []), fld(send(l_motionRectangle, jm_getRectangle, []), f_y))),
                if(cmp(lt, l_newWidth, fld(send(l_motionRectangle, jm_getRectangle, []), f_width)), [
                    set(l_newWidth, fld(send(l_motionRectangle, jm_getRectangle, []), f_width))], []),
                if(cmp(lt, l_newHeight, fld(send(l_motionRectangle, jm_getRectangle, []), f_height)), [
                    set(l_newHeight, fld(send(l_motionRectangle, jm_getRectangle, []), f_height))], []),
                do(send(send(l_motionRectangle, jm_getRectangle, []), jm_setSize, [l_newWidth, l_newHeight])),
                ret(true)], [])]),
        ret(false)]).

    
jmethod('JcAllMotionRectangles', i, jm_addPixelDeltaToAMotionRectangle, [l_pixelDelta],
    [nop,
        if(not(send(this, jm_addPixelDeltaToExistingMotionRectangle, [l_pixelDelta])), [
            local(l_newRectangle, new('JcRectangle', [send(send(l_pixelDelta, jm_getPoint, []), jm_getX, []), send(send(l_pixelDelta, jm_getPoint, []), jm_getY, []), 1, 1])),
            local(l_motionRectangle, new('JcMotionRectangle', [l_newRectangle])),
            do(send(send(l_motionRectangle, jm_getPixelDeltaVector, []), jm_add, [l_pixelDelta])),
            do(send(send(this, jm_getVector, []), jm_add, [l_motionRectangle]))], [])]).

    
jmethod('JcAllMotionRectangles', i, jm_shouldPixelDeltaPartOfMotionRectangle, [l_motionRectangle, l_pixelDelta],
    [nop,
        local(l_isPixelLeftOfTheRectangle, false),
        if(cmp(gt, fld(send(l_motionRectangle, jm_getRectangle, []), f_y), send(send(l_pixelDelta, jm_getPoint, []), jm_getY, [])), [
            throw(new('JcException', ["PixelAboveTheRectangle"]))], []),
        if(cmp(gt, fld(send(l_motionRectangle, jm_getRectangle, []), f_x), send(send(l_pixelDelta, jm_getPoint, []), jm_getX, [])), [
            set(l_isPixelLeftOfTheRectangle, true)], []),
        if(not(l_isPixelLeftOfTheRectangle), [
            ret(send(this, jm_isPixelDeltaLikelyPartOfMotionRectangle, [l_motionRectangle, l_pixelDelta]))], []),
        ret(false)]).

    
jmethod('JcAllMotionRectangles', i, jm_isPixelDeltaLikelyPartOfMotionRectangle, [l_motionRectangle, l_pixelDelta],
    [nop,
        local(l_maxX, bin(i, add, fld(send(l_motionRectangle, jm_getRectangle, []), f_x), fld(send(l_motionRectangle, jm_getRectangle, []), f_width))),
        local(l_maxY, bin(i, add, fld(send(l_motionRectangle, jm_getRectangle, []), f_y), fld(send(l_motionRectangle, jm_getRectangle, []), f_height))),
        local(l_horizontalDistance, bin(i, sub, send(send(l_pixelDelta, jm_getPoint, []), jm_getX, []), l_maxX)),
        local(l_verticalDistance, bin(i, sub, send(send(l_pixelDelta, jm_getPoint, []), jm_getY, []), l_maxY)),
        if(and(cmp(lt, l_horizontalDistance, fld(this, f_MAX_PIXEL_DISTANCE_THRESHOLD)), cmp(lt, l_verticalDistance, fld(this, f_MAX_PIXEL_DISTANCE_THRESHOLD))), [
            ret(true)], []),
        ret(false)]).

