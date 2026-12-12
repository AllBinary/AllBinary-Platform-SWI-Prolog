% Generated Code Do Not Modify

jclass('JcInput', 'JObject', [], [f_id = 0, f_name = null], [], 'org.allbinary.game.input', class).

jmethod('JcInput', s, jclinit, [],
    [nop]).

    
jmethod('JcInput', s, jnew, [l_id, l_name],
    [ret(alloc('JcInput', jinit_JcInput, [l_id, l_name], false))]).

jmethod('JcInput', i, jinit_JcInput, [l_id, l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        do(send(this, jm_setId, [l_id])),
        do(send(this, jm_setName, [l_name]))]).

    
jmethod('JcInput', i, jm_getId, [],
    [nop,
        ret(fld(this, f_id))]).

    
jmethod('JcInput', i, jm_setId, [l_key],
    [nop,
        set(fld(this, f_id), l_key)]).

    
jmethod('JcInput', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcInput', i, jm_setName, [l_keyName],
    [nop,
        set(fld(this, f_name), l_keyName)]).

    
jmethod('JcInput', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Name: "])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" Id: "])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getId, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

