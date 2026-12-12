% Generated Code Do Not Modify

jclass('JcGameState', 'JObject', [], [f_name = null], [], 'org.allbinary.game.state', class).

jmethod('JcGameState', s, jclinit, [],
    [nop]).

    
jmethod('JcGameState', s, jnew, [l_name, l_state],
    [ret(alloc('JcGameState', jinit_JcGameState, [l_name, l_state], false))]).

jmethod('JcGameState', i, jinit_JcGameState, [l_name, l_state],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcGameState', i, jm_toString, [],
    [nop,
        ret(fld(this, f_name))]).

