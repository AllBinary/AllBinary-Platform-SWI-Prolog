% Generated Code Do Not Modify

jclass('JcExceptionFactory', 'JObject', [], [], [], 'org.allbinary.logic.communication.log', class).

jmethod('JcExceptionFactory', s, jclinit, [],
    [nop]).

jmethod('JcExceptionFactory', s, jnew, [],
    [ret(alloc('JcExceptionFactory', jinit_JcExceptionFactory, [], false))]).

jmethod('JcExceptionFactory', i, jinit_JcExceptionFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcExceptionFactory', s, jm_createThrowable, [l_message],
    [nop,
        ret(new('JcThrowable', [l_message]))]).

