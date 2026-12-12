% Generated Code Do Not Modify

jclass('JcPlayerType', 'JObject', [], [f_id = 0, f_name = null], [], 'org.allbinary.game', class).

jmethod('JcPlayerType', s, jclinit, [],
    [nop]).

    
jmethod('JcPlayerType', s, jnew, [l_name, l_value],
    [ret(alloc('JcPlayerType', jinit_JcPlayerType, [l_name, l_value], false))]).

jmethod('JcPlayerType', i, jinit_JcPlayerType, [l_name, l_value],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_name), l_name),
        set(fld(this, f_id), l_value)]).

    
jmethod('JcPlayerType', i, jm_getId, [],
    [nop,
        ret(fld(this, f_id))]).

    
jmethod('JcPlayerType', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcPlayerType', i, jm_toString, [],
    [nop,
        ret(send(this, jm_getName, []))]).

