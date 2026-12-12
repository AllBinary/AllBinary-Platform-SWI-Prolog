% Generated Code Do Not Modify

jclass('JcJ2MEGameKey', 'JcInput', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcJ2MEGameKey', s, jclinit, [],
    [nop,
        do(scall('JcInput', jclinit, []))]).

    
jmethod('JcJ2MEGameKey', s, jnew, [l_key, l_keyName],
    [ret(alloc('JcJ2MEGameKey', jinit_JcJ2MEGameKey, [l_key, l_keyName], false))]).

jmethod('JcJ2MEGameKey', i, jinit_JcJ2MEGameKey, [l_key, l_keyName],
    [nop,
        do(nv(this, 'JcInput', jinit_JcInput, [l_key, l_keyName])),
        local(l_id, send(this, jm_getId, [])),
        if(cmp(ge, l_id, 0), [
            local(l_inputFactory, scall('JcInputFactory', jm_getInstance, [])),
            do(send(l_inputFactory, jm_add, [l_id, this]))], [])]).

    
jmethod('JcJ2MEGameKey', i, jm_toString, [],
    [nop,
        ret(send(send(send(new('JcStringMaker', []), jm_append, ["J2MEGameKey: "]), jm_append, [sup(this, 'JcInput', jm_toString, [])]), jm_toString, []))]).

    
jmethod('JcJ2MEGameKey', s, jm_getString, [l_keyCode],
    [nop,
        local(l_input, send(scall('JcInputFactory', jm_getInstance, []), jm_getInstanceById, [l_keyCode])),
        if(ne(l_input, null), [
            ret(send(l_input, jm_getName, []))], [
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))])]).

