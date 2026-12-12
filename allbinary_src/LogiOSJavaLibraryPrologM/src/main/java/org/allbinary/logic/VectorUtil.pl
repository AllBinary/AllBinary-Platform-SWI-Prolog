% Generated Code Do Not Modify

jclass('JcVectorUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic', class).

jmethod('JcVectorUtil', s, jclinit, [],
    [nop,
        set(sf('JcVectorUtil', 'instance'), new('JcVectorUtil', []))]).

jmethod('JcVectorUtil', s, jnew, [],
    [ret(alloc('JcVectorUtil', jinit_JcVectorUtil, [], false))]).

jmethod('JcVectorUtil', i, jinit_JcVectorUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcVectorUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcVectorUtil', 'instance'))]).

    
jmethod('JcVectorUtil', i, jm_getSize, [l_anyType],
    [nop,
        local(l_vector, l_anyType),
        ret(send(l_vector, jm_size, []))]).

    
jmethod('JcVectorUtil', i, jm_elementAt, [l_anyType, l_index],
    [nop,
        local(l_vector, l_anyType),
        ret(send(l_vector, jm_elementAt, [l_index]))]).

