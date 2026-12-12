% Generated Code Do Not Modify

jclass('JcMotionRecognizer', 'JObject', [], [], [], 'org.allbinary.input.motion', class).

jmethod('JcMotionRecognizer', s, jclinit, [],
    [nop]).

jmethod('JcMotionRecognizer', s, jnew, [],
    [ret(alloc('JcMotionRecognizer', jinit_JcMotionRecognizer, [], false))]).

jmethod('JcMotionRecognizer', i, jinit_JcMotionRecognizer, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMotionRecognizer', i, jm_processStartMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop]).

    
jmethod('JcMotionRecognizer', i, jm_processEndMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop]).

    
jmethod('JcMotionRecognizer', i, jm_processDraggedMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop]).

