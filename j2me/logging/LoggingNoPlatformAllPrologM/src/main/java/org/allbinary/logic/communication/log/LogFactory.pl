% Generated Code Do Not Modify

jclass('JcLogFactory', 'JObject', [], [], [], 'org.allbinary.logic.communication.log', class).

jmethod('JcLogFactory', s, jclinit, [],
    [nop]).

jmethod('JcLogFactory', s, jnew, [],
    [ret(alloc('JcLogFactory', jinit_JcLogFactory, [], false))]).

jmethod('JcLogFactory', i, jinit_JcLogFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLogFactory', s, jm_getInstanceNoF, [l_specialMessage, l_anyType, l_exception],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcLogFactory', s, jm_getInstance, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcLogFactory', s, jm_getInstanceF, [l_specialMessage, l_anyType, l_functionName],
    [nop,
        throw(new('JcRuntimeException', []))]).

