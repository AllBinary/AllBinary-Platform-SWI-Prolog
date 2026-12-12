% Generated Code Do Not Modify

jclass('JcScrollMapDownGameInputProcessor', 'JcScrollMapGameInputProcessor', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcScrollMapDownGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcScrollMapGameInputProcessor', jclinit, []))]).

    
jmethod('JcScrollMapDownGameInputProcessor', s, jnew, [l_scrollMapPlayerGameInput],
    [ret(alloc('JcScrollMapDownGameInputProcessor', jinit_JcScrollMapDownGameInputProcessor, [l_scrollMapPlayerGameInput], false))]).

jmethod('JcScrollMapDownGameInputProcessor', i, jinit_JcScrollMapDownGameInputProcessor, [l_scrollMapPlayerGameInput],
    [nop,
        do(nv(this, 'JcScrollMapGameInputProcessor', jinit_JcScrollMapGameInputProcessor, [l_scrollMapPlayerGameInput]))]).

    
jmethod('JcScrollMapDownGameInputProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_scrollMapPlayerGameInput), jm_down, []))]).

