% Generated Code Do Not Modify

jclass('JcRTSPlayerGameInputProcessor', 'JcGameInputProcessor', [], [f_rtsPlayerGameInput = null], [], 'org.allbinary.game.input', class).

jmethod('JcRTSPlayerGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcGameInputProcessor', jclinit, []))]).

    
jmethod('JcRTSPlayerGameInputProcessor', s, jnew, [l_rtsPlayerGameInput],
    [ret(alloc('JcRTSPlayerGameInputProcessor', jinit_JcRTSPlayerGameInputProcessor, [l_rtsPlayerGameInput], false))]).

jmethod('JcRTSPlayerGameInputProcessor', i, jinit_JcRTSPlayerGameInputProcessor, [l_rtsPlayerGameInput],
    [nop,
        do(nv(this, 'JcGameInputProcessor', jinit_JcGameInputProcessor, [])),
        set(fld(this, f_rtsPlayerGameInput), l_rtsPlayerGameInput)]).

