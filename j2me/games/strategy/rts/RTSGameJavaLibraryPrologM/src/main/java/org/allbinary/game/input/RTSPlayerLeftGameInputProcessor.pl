% Generated Code Do Not Modify

jclass('JcRTSPlayerLeftGameInputProcessor', 'JcRTSPlayerGameInputProcessor', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcRTSPlayerLeftGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcRTSPlayerGameInputProcessor', jclinit, []))]).

    
jmethod('JcRTSPlayerLeftGameInputProcessor', s, jnew, [l_rtsPlayerGameInput],
    [ret(alloc('JcRTSPlayerLeftGameInputProcessor', jinit_JcRTSPlayerLeftGameInputProcessor, [l_rtsPlayerGameInput], false))]).

jmethod('JcRTSPlayerLeftGameInputProcessor', i, jinit_JcRTSPlayerLeftGameInputProcessor, [l_rtsPlayerGameInput],
    [nop,
        do(nv(this, 'JcRTSPlayerGameInputProcessor', jinit_JcRTSPlayerGameInputProcessor, [l_rtsPlayerGameInput]))]).

    
jmethod('JcRTSPlayerLeftGameInputProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_rtsPlayerGameInput), jm_left, []))]).

