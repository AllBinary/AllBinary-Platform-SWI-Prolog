% Generated Code Do Not Modify

jclass('JcBasicMotionGesturesHandler', 'JcBasicEventHandler', [], [], ['SINGLETON' = null], 'org.allbinary.input.motion.gesture.observer', class).

jmethod('JcBasicMotionGesturesHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcBasicMotionGesturesHandler', 'SINGLETON'), new('JcBasicMotionGesturesHandler', []))]).

    
jmethod('JcBasicMotionGesturesHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicMotionGesturesHandler', 'SINGLETON'))]).

    
jmethod('JcBasicMotionGesturesHandler', s, jnew, [],
    [ret(alloc('JcBasicMotionGesturesHandler', jinit_JcBasicMotionGesturesHandler, [], false))]).

jmethod('JcBasicMotionGesturesHandler', i, jinit_JcBasicMotionGesturesHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcBasicMotionGesturesHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_baseMotionGestureEventListener, l_eventListenerInterface),
        do(send(l_baseMotionGestureEventListener, jm_onMotionGestureEvent, [l_eventObject]))]).

