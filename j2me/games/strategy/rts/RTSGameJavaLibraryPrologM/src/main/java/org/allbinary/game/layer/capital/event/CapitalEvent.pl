% Generated Code Do Not Modify

jclass('JcCapitalEvent', 'JcAllBinaryEventObject', [], [f_value = 0], [], 'org.allbinary.game.layer.capital.event', class).

jmethod('JcCapitalEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcCapitalEvent', s, jnew, [l_anyType],
    [ret(alloc('JcCapitalEvent', jinit_JcCapitalEvent, [l_anyType], false))]).

jmethod('JcCapitalEvent', i, jinit_JcCapitalEvent, [l_anyType],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType]))]).

    
jmethod('JcCapitalEvent', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [jesc("CapitalEvent: Value: \\n")])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getValue, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcCapitalEvent', i, jm_getValue, [],
    [nop,
        ret(fld(this, f_value))]).

    
jmethod('JcCapitalEvent', i, jm_setValue, [l_value],
    [nop,
        set(fld(this, f_value), l_value)]).

