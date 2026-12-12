% Generated Code Do Not Modify

jclass('JcScrolledMotionGesturesHandler', 'JcBasicEventHandler', [], [], ['SINGLETON' = null], 'org.allbinary.input.motion.gesture.observer', class).

jmethod('JcScrolledMotionGesturesHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcScrolledMotionGesturesHandler', 'SINGLETON'), new('JcScrolledMotionGesturesHandler', []))]).

    
jmethod('JcScrolledMotionGesturesHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcScrolledMotionGesturesHandler', 'SINGLETON'))]).

    
jmethod('JcScrolledMotionGesturesHandler', s, jnew, [],
    [ret(alloc('JcScrolledMotionGesturesHandler', jinit_JcScrolledMotionGesturesHandler, [], false))]).

jmethod('JcScrolledMotionGesturesHandler', i, jinit_JcScrolledMotionGesturesHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcScrolledMotionGesturesHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_baseMotionGestureEventListener, l_eventListenerInterface),
        do(send(l_baseMotionGestureEventListener, jm_onScrolledMotionGestureEvent, [l_eventObject]))]).

