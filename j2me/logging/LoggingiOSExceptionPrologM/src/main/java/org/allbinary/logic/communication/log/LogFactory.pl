% Generated Code Do Not Modify

jclass('JcLogFactory', 'JObject', [], [], ['LOG' = null], 'org.allbinary.logic.communication.log', class).

jmethod('JcLogFactory', s, jclinit, [],
    [nop,
        set(sf('JcLogFactory', 'LOG'), new('JcLog', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)]))]).

jmethod('JcLogFactory', s, jnew, [],
    [ret(alloc('JcLogFactory', jinit_JcLogFactory, [], false))]).

jmethod('JcLogFactory', i, jinit_JcLogFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLogFactory', s, jm_getInstance, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [nop,
        ret(new('JcLog', [l_specialMessage, l_anyType, l_functionName, l_exception]))]).

    
jmethod('JcLogFactory', s, jm_getInstanceF, [l_specialMessage, l_anyType, l_functionName],
    [nop,
        ret(sf('JcLogFactory', 'LOG'))]).

