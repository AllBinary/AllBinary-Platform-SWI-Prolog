% Generated Code Do Not Modify

jclass('JcRTSPlayerRightGameInputProcessor', 'JcRTSPlayerGameInputProcessor', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcRTSPlayerRightGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcRTSPlayerGameInputProcessor', jclinit, []))]).

    
jmethod('JcRTSPlayerRightGameInputProcessor', s, jnew, [l_rtsPlayerGameInput],
    [ret(alloc('JcRTSPlayerRightGameInputProcessor', jinit_JcRTSPlayerRightGameInputProcessor, [l_rtsPlayerGameInput], false))]).

jmethod('JcRTSPlayerRightGameInputProcessor', i, jinit_JcRTSPlayerRightGameInputProcessor, [l_rtsPlayerGameInput],
    [nop,
        do(nv(this, 'JcRTSPlayerGameInputProcessor', jinit_JcRTSPlayerGameInputProcessor, [l_rtsPlayerGameInput]))]).

    
jmethod('JcRTSPlayerRightGameInputProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_rtsPlayerGameInput), jm_right, []))]).

