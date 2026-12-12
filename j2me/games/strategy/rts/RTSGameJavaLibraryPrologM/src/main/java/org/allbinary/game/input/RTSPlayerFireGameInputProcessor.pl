% Generated Code Do Not Modify

jclass('JcRTSPlayerFireGameInputProcessor', 'JcRTSPlayerGameInputProcessor', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcRTSPlayerFireGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcRTSPlayerGameInputProcessor', jclinit, []))]).

    
jmethod('JcRTSPlayerFireGameInputProcessor', s, jnew, [l_rtsPlayerGameInput],
    [ret(alloc('JcRTSPlayerFireGameInputProcessor', jinit_JcRTSPlayerFireGameInputProcessor, [l_rtsPlayerGameInput], false))]).

jmethod('JcRTSPlayerFireGameInputProcessor', i, jinit_JcRTSPlayerFireGameInputProcessor, [l_rtsPlayerGameInput],
    [nop,
        do(nv(this, 'JcRTSPlayerGameInputProcessor', jinit_JcRTSPlayerGameInputProcessor, [l_rtsPlayerGameInput]))]).

    
jmethod('JcRTSPlayerFireGameInputProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_rtsPlayerGameInput), jm_addForRemoval, [l_gameKeyEvent]))]).

