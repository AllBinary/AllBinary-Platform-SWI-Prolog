% Generated Code Do Not Modify

jclass('JcNoMotionEventProcessor', 'JcMotionEventProcessor', [], [], ['SINGLETON' = null], 'org.allbinary.android.input.motion', class).

jmethod('JcNoMotionEventProcessor', s, jclinit, [],
    [nop,
        do(scall('JcMotionEventProcessor', jclinit, [])),
        set(sf('JcNoMotionEventProcessor', 'SINGLETON'), new('JcMotionEventProcessor', []))]).

jmethod('JcNoMotionEventProcessor', s, jnew, [],
    [ret(alloc('JcNoMotionEventProcessor', jinit_JcNoMotionEventProcessor, [], false))]).

jmethod('JcNoMotionEventProcessor', i, jinit_JcNoMotionEventProcessor, [],
    [do(nv(this, 'JcMotionEventProcessor', jinit_JcMotionEventProcessor, []))]).

    
jmethod('JcNoMotionEventProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNoMotionEventProcessor', 'SINGLETON'))]).

