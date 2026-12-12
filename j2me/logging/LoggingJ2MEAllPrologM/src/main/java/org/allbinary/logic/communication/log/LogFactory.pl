% Generated Code Do Not Modify

jclass('JcLogFactory', 'JObject', [], [], [], 'org.allbinary.logic.communication.log', class).

jmethod('JcLogFactory', s, jclinit, [],
    [nop]).

jmethod('JcLogFactory', s, jnew, [],
    [ret(alloc('JcLogFactory', jinit_JcLogFactory, [], false))]).

jmethod('JcLogFactory', i, jinit_JcLogFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLogFactory', s, jm_getInstanceD, [],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_nullUtil, scall('JcNullUtil', jm_getInstance, [])),
        ret(new('JcLog', [fld(l_stringUtil, f_EMPTY_STRING), fld(l_nullUtil, f_NULL_OBJECT), fld(l_stringUtil, f_EMPTY_STRING), fld(l_nullUtil, f_NULL_OBJECT)]))]).

    
jmethod('JcLogFactory', s, jm_getInstanceNoF, [l_specialMessage, l_anyType, l_exception],
    [nop,
        ret(new('JcLog', [l_specialMessage, l_anyType, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), l_exception]))]).

    
jmethod('JcLogFactory', s, jm_getInstance, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [nop,
        ret(new('JcLog', [l_specialMessage, l_anyType, l_functionName, l_exception]))]).

    
jmethod('JcLogFactory', s, jm_getInstanceF, [l_specialMessage, l_anyType, l_functionName],
    [nop,
        local(l_nullUtil, scall('JcNullUtil', jm_getInstance, [])),
        ret(new('JcLog', [l_specialMessage, l_anyType, l_functionName, fld(l_nullUtil, f_NULL_OBJECT)]))]).

