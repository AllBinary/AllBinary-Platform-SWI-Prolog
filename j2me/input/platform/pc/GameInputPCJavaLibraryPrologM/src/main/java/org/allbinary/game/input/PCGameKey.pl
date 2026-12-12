% Generated Code Do Not Modify

jclass('JcPCGameKey', 'JcInput', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcPCGameKey', s, jclinit, [],
    [nop,
        do(scall('JcInput', jclinit, []))]).

    
jmethod('JcPCGameKey', s, jnew, [l_keyCode, l_name],
    [ret(alloc('JcPCGameKey', jinit_JcPCGameKey, [l_keyCode, l_name], false))]).

jmethod('JcPCGameKey', i, jinit_JcPCGameKey, [l_keyCode, l_name],
    [nop,
        do(nv(this, 'JcInput', jinit_JcInput, [l_keyCode, l_name])),
        local(l_id, send(this, jm_getId, [])),
        if(cmp(ge, l_id, 0), [
            do(send(scall('JcInputFactory', jm_getInstance, []), jm_add, [l_id, this]))], [])]).

    
jmethod('JcPCGameKey', i, jm_toString, [],
    [nop,
        ret(cat(str("PCGameKey: "), str(sup(this, 'JcInput', jm_toString, []))))]).

    
jmethod('JcPCGameKey', s, jm_getString, [l_keyCode],
    [nop,
        local(l_input, send(scall('JcInputFactory', jm_getInstance, []), jm_getInstanceById, [l_keyCode])),
        if(ne(l_input, null), [
            ret(send(l_input, jm_getName, []))], [
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))])]).

