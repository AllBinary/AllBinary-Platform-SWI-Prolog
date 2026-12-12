% Generated Code Do Not Modify

jclass('JcScrollMapUpGameInputProcessor', 'JcScrollMapGameInputProcessor', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcScrollMapUpGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcScrollMapGameInputProcessor', jclinit, []))]).

    
jmethod('JcScrollMapUpGameInputProcessor', s, jnew, [l_scrollMapPlayerGameInput],
    [ret(alloc('JcScrollMapUpGameInputProcessor', jinit_JcScrollMapUpGameInputProcessor, [l_scrollMapPlayerGameInput], false))]).

jmethod('JcScrollMapUpGameInputProcessor', i, jinit_JcScrollMapUpGameInputProcessor, [l_scrollMapPlayerGameInput],
    [nop,
        do(nv(this, 'JcScrollMapGameInputProcessor', jinit_JcScrollMapGameInputProcessor, [l_scrollMapPlayerGameInput]))]).

    
jmethod('JcScrollMapUpGameInputProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_scrollMapPlayerGameInput), jm_up, []))]).

