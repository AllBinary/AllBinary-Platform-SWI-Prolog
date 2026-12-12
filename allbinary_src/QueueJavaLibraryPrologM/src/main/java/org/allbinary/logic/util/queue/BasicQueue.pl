% Generated Code Do Not Modify

jclass('JcBasicQueue', 'JObject', [], [f_queueVector = null], [], 'org.allbinary.logic.util.queue', class).

jmethod('JcBasicQueue', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicQueue', s, jnew, [],
    [ret(alloc('JcBasicQueue', jinit_JcBasicQueue, [], false))]).

jmethod('JcBasicQueue', i, jinit_JcBasicQueue, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_queueVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcBasicQueue', i, jm_offer, [l_anyType],
    [nop,
        do(send(fld(this, f_queueVector), jm_add, [l_anyType])),
        ret(true)]).

    
jmethod('JcBasicQueue', i, jm_remove, [l_anyType],
    [nop,
        do(send(fld(this, f_queueVector), jm_remove, [l_anyType]))]).

    
jmethod('JcBasicQueue', i, jm_removeLast, [],
    [nop,
        local(l_anyType, send(fld(this, f_queueVector), jm_get, [bin(i, sub, send(fld(this, f_queueVector), jm_size, []), 1)])),
        do(send(fld(this, f_queueVector), jm_remove, [l_anyType])),
        ret(l_anyType)]).

