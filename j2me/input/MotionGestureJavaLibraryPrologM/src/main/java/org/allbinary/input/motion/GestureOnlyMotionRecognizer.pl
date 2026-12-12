% Generated Code Do Not Modify

jclass('JcGestureOnlyMotionRecognizer', 'JcMotionRecognizer', [], [f_motionGestureRecognizer = null, f_id = 0], ['index' = 0, 'pointCircularPool' = null], 'org.allbinary.input.motion', class).

jmethod('JcGestureOnlyMotionRecognizer', s, jclinit, [],
    [nop,
        do(scall('JcMotionRecognizer', jclinit, [])),
        set(sf('JcGestureOnlyMotionRecognizer', 'index'), 0),
        set(sf('JcGestureOnlyMotionRecognizer', 'pointCircularPool'), new('JcGPointCircularPool', [40]))]).

    
jmethod('JcGestureOnlyMotionRecognizer', s, jnew, [],
    [ret(alloc('JcGestureOnlyMotionRecognizer', jinit_JcGestureOnlyMotionRecognizer, [], false))]).

jmethod('JcGestureOnlyMotionRecognizer', i, jinit_JcGestureOnlyMotionRecognizer, [],
    [nop,
        do(nv(this, 'JcMotionRecognizer', jinit_JcMotionRecognizer, [])),
        set(fld(this, f_id), post(sf('JcGestureOnlyMotionRecognizer', 'index'), i, 1)),
        set(fld(this, f_motionGestureRecognizer), new('JcMotionGestureRecognizer', [fld(this, f_id)]))]).

    
jmethod('JcGestureOnlyMotionRecognizer', i, jm_processStartMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop,
        local(l_point, send(sf('JcGestureOnlyMotionRecognizer', 'pointCircularPool'), jm_getNextInstance, [])),
        do(send(l_point, jm_setX, [l_x])),
        do(send(l_point, jm_setY, [l_y])),
        do(send(fld(this, f_motionGestureRecognizer), jm_processPressedMotionEvent, [l_point, l_deviceId, l_modifiers]))]).

    
jmethod('JcGestureOnlyMotionRecognizer', i, jm_processEndMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop,
        local(l_point, send(sf('JcGestureOnlyMotionRecognizer', 'pointCircularPool'), jm_getNextInstance, [])),
        do(send(l_point, jm_setX, [l_x])),
        do(send(l_point, jm_setY, [l_y])),
        do(send(fld(this, f_motionGestureRecognizer), jm_processReleasedMotionEvent, [l_point, l_deviceId, l_modifiers]))]).

    
jmethod('JcGestureOnlyMotionRecognizer', i, jm_processDraggedMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop,
        local(l_point, send(sf('JcGestureOnlyMotionRecognizer', 'pointCircularPool'), jm_getNextInstance, [])),
        do(send(l_point, jm_setX, [l_x])),
        do(send(l_point, jm_setY, [l_y])),
        do(send(fld(this, f_motionGestureRecognizer), jm_processDraggedMotionEvent, [l_point, l_deviceId, l_modifiers]))]).

