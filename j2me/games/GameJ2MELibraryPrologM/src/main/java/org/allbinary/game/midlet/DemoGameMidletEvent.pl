% Generated Code Do Not Modify

jclass('JcDemoGameMidletEvent', 'JcAllBinaryEventObject', [], [f_demoGameMidletState = null], [], 'org.allbinary.game.midlet', class).

jmethod('JcDemoGameMidletEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcDemoGameMidletEvent', s, jnew, [l_anyType, l_demoGameMidletState],
    [ret(alloc('JcDemoGameMidletEvent', jinit_JcDemoGameMidletEvent, [l_anyType, l_demoGameMidletState], false))]).

jmethod('JcDemoGameMidletEvent', i, jinit_JcDemoGameMidletEvent, [l_anyType, l_demoGameMidletState],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType])),
        set(fld(this, f_demoGameMidletState), l_demoGameMidletState)]).

    
jmethod('JcDemoGameMidletEvent', i, jm_init, [l_anyType],
    [nop,
        do(send(this, jm_setSource, [l_anyType]))]).

    
jmethod('JcDemoGameMidletEvent', i, jm_setDemoGameMidletState, [l_demoGameMidletState],
    [nop,
        set(fld(this, f_demoGameMidletState), l_demoGameMidletState)]).

    
jmethod('JcDemoGameMidletEvent', i, jm_getDemoGameMidletState, [],
    [nop,
        ret(fld(this, f_demoGameMidletState))]).

