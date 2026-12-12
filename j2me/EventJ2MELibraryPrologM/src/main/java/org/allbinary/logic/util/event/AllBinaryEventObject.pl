% Generated Code Do Not Modify

jclass('JcAllBinaryEventObject', 'JObject', [], [f_source = null], ['NULL_EVENT' = null], 'org.allbinary.logic.util.event', class).

jmethod('JcAllBinaryEventObject', s, jclinit, [],
    [nop,
        set(sf('JcAllBinaryEventObject', 'NULL_EVENT'), new('JcAllBinaryEventObject', [fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)]))]).

    
jmethod('JcAllBinaryEventObject', s, jnew, [l_anyType],
    [ret(alloc('JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType], false))]).

jmethod('JcAllBinaryEventObject', i, jinit_JcAllBinaryEventObject, [l_anyType],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_source), l_anyType)]).

    
jmethod('JcAllBinaryEventObject', i, jm_getSource, [],
    [nop,
        ret(fld(this, f_source))]).

    
jmethod('JcAllBinaryEventObject', i, jm_setSource, [l_source],
    [nop,
        set(fld(this, f_source), l_source)]).

