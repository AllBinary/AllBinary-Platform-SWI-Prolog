% Generated Code Do Not Modify

jclass('JcScrollMapGameInputProcessor', 'JcGameInputProcessor', [], [f_scrollMapPlayerGameInput = null], [], 'org.allbinary.game.input', class).

jmethod('JcScrollMapGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcGameInputProcessor', jclinit, []))]).

    
jmethod('JcScrollMapGameInputProcessor', s, jnew, [l_scrollMapPlayerGameInput],
    [ret(alloc('JcScrollMapGameInputProcessor', jinit_JcScrollMapGameInputProcessor, [l_scrollMapPlayerGameInput], false))]).

jmethod('JcScrollMapGameInputProcessor', i, jinit_JcScrollMapGameInputProcessor, [l_scrollMapPlayerGameInput],
    [nop,
        do(nv(this, 'JcGameInputProcessor', jinit_JcGameInputProcessor, [])),
        set(fld(this, f_scrollMapPlayerGameInput), l_scrollMapPlayerGameInput)]).

