% Generated Code Do Not Modify

jclass('JcAllMotionRecognizer', 'JObject', [], [f_id = 0], ['index' = 0], 'org.allbinary.input.motion', class).

jmethod('JcAllMotionRecognizer', s, jclinit, [],
    [nop,
        set(sf('JcAllMotionRecognizer', 'index'), 0)]).

    
jmethod('JcAllMotionRecognizer', s, jnew, [],
    [ret(alloc('JcAllMotionRecognizer', jinit_JcAllMotionRecognizer, [], false))]).

jmethod('JcAllMotionRecognizer', i, jinit_JcAllMotionRecognizer, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_id), post(sf('JcAllMotionRecognizer', 'index'), i, 1))]).

    
jmethod('JcAllMotionRecognizer', i, jm_processStartMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop]).

    
jmethod('JcAllMotionRecognizer', i, jm_processEndMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop]).

    
jmethod('JcAllMotionRecognizer', i, jm_processDraggedMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop]).

    
jmethod('JcAllMotionRecognizer', i, jm_processMovedMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop]).

    
jmethod('JcAllMotionRecognizer', i, jm_processScrolledMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop]).

    
jmethod('JcAllMotionRecognizer', i, jm_getId, [],
    [nop,
        ret(fld(this, f_id))]).

