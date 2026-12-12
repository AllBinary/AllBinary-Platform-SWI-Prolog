% Generated Code Do Not Modify

jclass('JcGameType', 'JObject', [], [f_name = null], [], 'org.allbinary.game', class).

jmethod('JcGameType', s, jclinit, [],
    [nop]).

    
jmethod('JcGameType', s, jnew, [l_name],
    [ret(alloc('JcGameType', jinit_JcGameType, [l_name], false))]).

jmethod('JcGameType', i, jinit_JcGameType, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcGameType', i, jm_toString, [],
    [nop,
        ret(fld(this, f_name))]).

