% Generated Code Do Not Modify

jclass('JcFormPlayerGameInputProcessor', 'JcProcessor', [], [f_playerGameInputCompositeInterface = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcFormPlayerGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

    
jmethod('JcFormPlayerGameInputProcessor', s, jnew, [l_playerGameInputCompositeInterface],
    [ret(alloc('JcFormPlayerGameInputProcessor', jinit_JcFormPlayerGameInputProcessor, [l_playerGameInputCompositeInterface], false))]).

jmethod('JcFormPlayerGameInputProcessor', i, jinit_JcFormPlayerGameInputProcessor, [l_playerGameInputCompositeInterface],
    [nop,
        do(nv(this, 'JcProcessor', jinit_JcProcessor, [])),
        set(fld(this, f_playerGameInputCompositeInterface), l_playerGameInputCompositeInterface)]).

    
jmethod('JcFormPlayerGameInputProcessor', i, jm_process, [],
    [nop,
        do(send(send(fld(this, f_playerGameInputCompositeInterface), jm_getPlayerGameInput, []), jm_update, []))]).

