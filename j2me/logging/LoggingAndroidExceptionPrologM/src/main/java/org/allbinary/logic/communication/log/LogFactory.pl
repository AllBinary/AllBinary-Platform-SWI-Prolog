% Generated Code Do Not Modify

jclass('JcLogFactory', 'JObject', [], [], [], 'org.allbinary.logic.communication.log', class).

jmethod('JcLogFactory', s, jclinit, [],
    [nop]).

jmethod('JcLogFactory', s, jnew, [],
    [ret(alloc('JcLogFactory', jinit_JcLogFactory, [], false))]).

jmethod('JcLogFactory', i, jinit_JcLogFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLogFactory', s, jm_getInstance, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [nop,
        ret(new('JcLog', [l_specialMessage, l_anyType, l_functionName, l_exception]))]).

    
jmethod('JcLogFactory', s, jm_getInstanceF, [l_specialMessage, l_anyType, l_functionName],
    [nop,
        ret(null)]).

    
jmethod('JcLogFactory', s, jm_getInstanceSE, [l_specialMessage, l_className, l_functionName, l_exception],
    [nop,
        ret(scall('JcLogFactory', jm_getInstance, [l_specialMessage, l_className, l_functionName, l_exception]))]).

