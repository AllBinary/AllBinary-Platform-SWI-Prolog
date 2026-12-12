% Generated Code Do Not Modify

jclass('JcScrollMapRightGameInputProcessor', 'JcScrollMapGameInputProcessor', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcScrollMapRightGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcScrollMapGameInputProcessor', jclinit, []))]).

    
jmethod('JcScrollMapRightGameInputProcessor', s, jnew, [l_scrollMapPlayerGameInput],
    [ret(alloc('JcScrollMapRightGameInputProcessor', jinit_JcScrollMapRightGameInputProcessor, [l_scrollMapPlayerGameInput], false))]).

jmethod('JcScrollMapRightGameInputProcessor', i, jinit_JcScrollMapRightGameInputProcessor, [l_scrollMapPlayerGameInput],
    [nop,
        do(nv(this, 'JcScrollMapGameInputProcessor', jinit_JcScrollMapGameInputProcessor, [l_scrollMapPlayerGameInput]))]).

    
jmethod('JcScrollMapRightGameInputProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_scrollMapPlayerGameInput), jm_right, []))]).

