% Generated Code Do Not Modify

jclass('JcAllMotionRecognizer', 'JcMotionRecognizer', [], [f_logUtil = null, f_motionGestureRecognizer = null, f_touchButtonProcessing = false, f_touchButtonRecognizer = null, f_id = 0, f_lastX = 0, f_lastY = 0], ['index' = 0, 'pointCircularPool' = null], 'org.allbinary.input.motion', class).

jmethod('JcAllMotionRecognizer', s, jclinit, [],
    [nop,
        do(scall('JcMotionRecognizer', jclinit, [])),
        set(sf('JcAllMotionRecognizer', 'index'), 0),
        set(sf('JcAllMotionRecognizer', 'pointCircularPool'), new('JcGPointCircularPool', [40]))]).

    
jmethod('JcAllMotionRecognizer', s, jnew, [],
    [ret(alloc('JcAllMotionRecognizer', jinit_JcAllMotionRecognizer, [], false))]).

jmethod('JcAllMotionRecognizer', i, jinit_JcAllMotionRecognizer, [],
    [nop,
        do(nv(this, 'JcMotionRecognizer', jinit_JcMotionRecognizer, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_touchButtonProcessing), false),
        set(fld(this, f_id), post(sf('JcAllMotionRecognizer', 'index'), i, 1)),
        set(fld(this, f_motionGestureRecognizer), new('JcMotionGestureRecognizer', [fld(this, f_id)])),
        set(fld(this, f_touchButtonRecognizer), new('JcTouchButtonRecognizer', []))]).

    
jmethod('JcAllMotionRecognizer', i, jm_processStartMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop,
        if(send(fld(this, f_touchButtonRecognizer), jm_pressTouchButtonInput, [l_x, l_y, l_deviceId]), [
            set(fld(this, f_touchButtonProcessing), true)], []),
        if(not(fld(this, f_touchButtonProcessing)), [
            local(l_point, send(sf('JcAllMotionRecognizer', 'pointCircularPool'), jm_getNextInstance, [])),
            do(send(l_point, jm_setX, [l_x])),
            do(send(l_point, jm_setY, [l_y])),
            do(send(fld(this, f_motionGestureRecognizer), jm_processPressedMotionEvent, [l_point, l_deviceId, l_modifiers]))], [])]).

    
jmethod('JcAllMotionRecognizer', i, jm_processEndMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop,
        if(send(fld(this, f_touchButtonRecognizer), jm_releaseTouchButtonInput, [l_x, l_y, l_deviceId]), [], []),
        if(not(fld(this, f_touchButtonProcessing)), [
            local(l_point, send(sf('JcAllMotionRecognizer', 'pointCircularPool'), jm_getNextInstance, [])),
            do(send(l_point, jm_setX, [l_x])),
            do(send(l_point, jm_setY, [l_y])),
            do(send(fld(this, f_motionGestureRecognizer), jm_processReleasedMotionEvent, [l_point, l_deviceId, l_modifiers]))], []),
        if(fld(this, f_touchButtonProcessing), [
            set(fld(this, f_touchButtonProcessing), false)], [])]).

    
jmethod('JcAllMotionRecognizer', i, jm_processDraggedMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop,
        if(fld(this, f_touchButtonProcessing), [
            do(send(fld(this, f_touchButtonRecognizer), jm_pressTouchButtonInput, [l_x, l_y, l_deviceId]))], []),
        if(not(fld(this, f_touchButtonProcessing)), [
            local(l_point, send(sf('JcAllMotionRecognizer', 'pointCircularPool'), jm_getNextInstance, [])),
            do(send(l_point, jm_setX, [l_x])),
            do(send(l_point, jm_setY, [l_y])),
            do(send(fld(this, f_motionGestureRecognizer), jm_processDraggedMotionEvent, [l_point, l_deviceId, l_modifiers]))], [])]).

    
jmethod('JcAllMotionRecognizer', i, jm_processMovedMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop,
        if(or(ne(l_x, fld(this, f_lastX)), ne(l_y, fld(this, f_lastY))), [
            set(fld(this, f_lastX), l_x),
            set(fld(this, f_lastY), l_y),
            local(l_point, send(sf('JcAllMotionRecognizer', 'pointCircularPool'), jm_getNextInstance, [])),
            do(send(l_point, jm_setX, [l_x])),
            do(send(l_point, jm_setY, [l_y])),
            do(send(fld(this, f_motionGestureRecognizer), jm_processMovedMotionEvent, [l_point, l_deviceId, l_modifiers]))], [])]).

    
jmethod('JcAllMotionRecognizer', i, jm_processScrolledMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop,
        local(l_point, send(sf('JcAllMotionRecognizer', 'pointCircularPool'), jm_getNextInstance, [])),
        do(send(l_point, jm_setX, [l_x])),
        do(send(l_point, jm_setY, [l_y])),
        do(send(fld(this, f_motionGestureRecognizer), jm_processScrolledMotionEvent, [l_point, l_deviceId, l_modifiers]))]).

    
jmethod('JcAllMotionRecognizer', i, jm_getMotionGestureRecognizer, [],
    [nop,
        ret(fld(this, f_motionGestureRecognizer))]).

