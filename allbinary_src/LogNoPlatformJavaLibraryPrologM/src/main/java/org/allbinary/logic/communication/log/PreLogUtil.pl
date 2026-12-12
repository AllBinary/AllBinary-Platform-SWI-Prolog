% Generated Code Do Not Modify

jclass('JcPreLogUtil', 'JObject', [], [], [], 'org.allbinary.logic.communication.log', class).

jmethod('JcPreLogUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcPreLogUtil', s, jnew, [],
    [ret(alloc('JcPreLogUtil', jinit_JcPreLogUtil, [], false))]).

jmethod('JcPreLogUtil', i, jinit_JcPreLogUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPreLogUtil', s, jm_put, [l_specialMessage, l_anyType, l_functionName],
    [nop,
        do(scall('JcPreLogUtil', jm_putOE, [l_specialMessage, l_anyType, l_functionName, fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)]))]).

    
jmethod('JcPreLogUtil', s, jm_putOE, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcPreLogUtil', s, jm_putSE, [l_specialMessage, l_className, l_functionName, l_exception],
    [nop,
        throw(new('JcRuntimeException', []))]).

