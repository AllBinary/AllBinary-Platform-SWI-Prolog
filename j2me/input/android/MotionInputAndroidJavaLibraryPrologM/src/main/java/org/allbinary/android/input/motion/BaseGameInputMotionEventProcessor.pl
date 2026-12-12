% Generated Code Do Not Modify

jclass('JcBaseGameInputMotionEventProcessor', 'JcMotionEventProcessor', [], [f_commonStrings = null, f_gameMotionGestureListener = null], [], 'org.allbinary.android.input.motion', class).

jmethod('JcBaseGameInputMotionEventProcessor', s, jclinit, [],
    [nop,
        do(scall('JcMotionEventProcessor', jclinit, []))]).

    
jmethod('JcBaseGameInputMotionEventProcessor', s, jnew, [],
    [ret(alloc('JcBaseGameInputMotionEventProcessor', jinit_JcBaseGameInputMotionEventProcessor, [], false))]).

jmethod('JcBaseGameInputMotionEventProcessor', i, jinit_JcBaseGameInputMotionEventProcessor, [],
    [nop,
        do(nv(this, 'JcMotionEventProcessor', jinit_JcMotionEventProcessor, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_gameMotionGestureListener), new('JcGameMotionGestureListener', [scall('JcMotionGestureReceiveInterfaceFactory', jm_getInstance, [])])),
        do(send(this, jm_addListener, []))]).

    
jmethod('JcBaseGameInputMotionEventProcessor', i, jm_process, [l_motionEvent],
    [nop]).

    
jmethod('JcBaseGameInputMotionEventProcessor', i, jm_addListener, [],
    [nop,
        local(l_motionGesturesHandler, scall('JcBasicMotionGesturesHandler', jm_getInstance, [])),
        do(send(l_motionGesturesHandler, jm_addListenerInterface, [fld(this, f_gameMotionGestureListener)]))]).

