% Generated Code Do Not Modify

jclass('JcOnlyTouchButtonRecognizer', 'JcMotionRecognizer', [], [f_touchButtonRecognizer = null, f_touchButtonProcessing = false], [], 'org.allbinary.input.motion', class).

jmethod('JcOnlyTouchButtonRecognizer', s, jclinit, [],
    [nop,
        do(scall('JcMotionRecognizer', jclinit, []))]).

    
jmethod('JcOnlyTouchButtonRecognizer', s, jnew, [],
    [ret(alloc('JcOnlyTouchButtonRecognizer', jinit_JcOnlyTouchButtonRecognizer, [], false))]).

jmethod('JcOnlyTouchButtonRecognizer', i, jinit_JcOnlyTouchButtonRecognizer, [],
    [nop,
        do(nv(this, 'JcMotionRecognizer', jinit_JcMotionRecognizer, [])),
        set(fld(this, f_touchButtonProcessing), false),
        set(fld(this, f_touchButtonRecognizer), new('JcTouchButtonRecognizer', []))]).

    
jmethod('JcOnlyTouchButtonRecognizer', i, jm_processStartMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop,
        if(send(fld(this, f_touchButtonRecognizer), jm_pressTouchButtonInput, [l_x, l_y, l_deviceId]), [
            set(fld(this, f_touchButtonProcessing), true)], [])]).

    
jmethod('JcOnlyTouchButtonRecognizer', i, jm_processEndMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop,
        if(fld(this, f_touchButtonProcessing), [
            set(fld(this, f_touchButtonProcessing), false)], []),
        if(send(fld(this, f_touchButtonRecognizer), jm_releaseTouchButtonInput, [l_x, l_y, l_deviceId]), [
            ret], [])]).

    
jmethod('JcOnlyTouchButtonRecognizer', i, jm_processDraggedMotionEvent, [l_x, l_y, l_deviceId, l_modifiers],
    [nop,
        if(fld(this, f_touchButtonProcessing), [
            do(send(fld(this, f_touchButtonRecognizer), jm_pressTouchButtonInput, [l_x, l_y, l_deviceId]))], [])]).

