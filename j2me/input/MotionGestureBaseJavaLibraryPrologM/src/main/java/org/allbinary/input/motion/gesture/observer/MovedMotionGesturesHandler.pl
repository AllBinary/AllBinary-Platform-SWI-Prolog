% Generated Code Do Not Modify

jclass('JcMovedMotionGesturesHandler', 'JcBasicEventHandler', [], [], ['SINGLETON' = null], 'org.allbinary.input.motion.gesture.observer', class).

jmethod('JcMovedMotionGesturesHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcMovedMotionGesturesHandler', 'SINGLETON'), new('JcMovedMotionGesturesHandler', []))]).

    
jmethod('JcMovedMotionGesturesHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMovedMotionGesturesHandler', 'SINGLETON'))]).

    
jmethod('JcMovedMotionGesturesHandler', s, jnew, [],
    [ret(alloc('JcMovedMotionGesturesHandler', jinit_JcMovedMotionGesturesHandler, [], false))]).

jmethod('JcMovedMotionGesturesHandler', i, jinit_JcMovedMotionGesturesHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcMovedMotionGesturesHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_baseMotionGestureEventListener, l_eventListenerInterface),
        do(send(l_baseMotionGestureEventListener, jm_onMotionGestureEvent, [l_eventObject]))]).

