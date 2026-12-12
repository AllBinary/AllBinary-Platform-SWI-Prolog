% Generated Code Do Not Modify

jclass('JcAnimationEventHandler', 'JcBasicEventHandler', [], [], ['eventHandler' = null], 'org.allbinary.animation', class).

jmethod('JcAnimationEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcAnimationEventHandler', 'eventHandler'), new('JcAnimationEventHandler', []))]).

    
jmethod('JcAnimationEventHandler', s, jnew, [],
    [ret(alloc('JcAnimationEventHandler', jinit_JcAnimationEventHandler, [], false))]).

jmethod('JcAnimationEventHandler', i, jinit_JcAnimationEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcAnimationEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAnimationEventHandler', 'eventHandler'))]).

