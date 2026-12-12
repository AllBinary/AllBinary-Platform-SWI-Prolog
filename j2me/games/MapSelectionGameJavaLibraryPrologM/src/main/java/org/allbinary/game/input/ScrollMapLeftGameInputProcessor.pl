% Generated Code Do Not Modify

jclass('JcScrollMapLeftGameInputProcessor', 'JcScrollMapGameInputProcessor', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcScrollMapLeftGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcScrollMapGameInputProcessor', jclinit, []))]).

    
jmethod('JcScrollMapLeftGameInputProcessor', s, jnew, [l_scrollMapPlayerGameInput],
    [ret(alloc('JcScrollMapLeftGameInputProcessor', jinit_JcScrollMapLeftGameInputProcessor, [l_scrollMapPlayerGameInput], false))]).

jmethod('JcScrollMapLeftGameInputProcessor', i, jinit_JcScrollMapLeftGameInputProcessor, [l_scrollMapPlayerGameInput],
    [nop,
        do(nv(this, 'JcScrollMapGameInputProcessor', jinit_JcScrollMapGameInputProcessor, [l_scrollMapPlayerGameInput]))]).

    
jmethod('JcScrollMapLeftGameInputProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_scrollMapPlayerGameInput), jm_left, []))]).

