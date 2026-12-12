% Generated Code Do Not Modify

jclass('JcCompleteMotionGestureInputToGameMotionGestureInput', 'JObject', [], [f_commonStrings = null], ['instance' = null], 'org.allbinary.input.motion', class).

jmethod('JcCompleteMotionGestureInputToGameMotionGestureInput', s, jclinit, [],
    [nop,
        set(sf('JcCompleteMotionGestureInputToGameMotionGestureInput', 'instance'), new('JcCompleteMotionGestureInputToGameMotionGestureInput', []))]).

jmethod('JcCompleteMotionGestureInputToGameMotionGestureInput', s, jnew, [],
    [ret(alloc('JcCompleteMotionGestureInputToGameMotionGestureInput', jinit_JcCompleteMotionGestureInputToGameMotionGestureInput, [], false))]).

jmethod('JcCompleteMotionGestureInputToGameMotionGestureInput', i, jinit_JcCompleteMotionGestureInputToGameMotionGestureInput, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcCompleteMotionGestureInputToGameMotionGestureInput', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCompleteMotionGestureInputToGameMotionGestureInput', 'instance'))]).

    
jmethod('JcCompleteMotionGestureInputToGameMotionGestureInput', i, jm_init, [],
    [nop,
        do(scall('JcPreLogUtil', jm_put, ["No Touch Button = No Compound Motion Gestures", this, fld(fld(this, f_commonStrings), f_INIT)]))]).

