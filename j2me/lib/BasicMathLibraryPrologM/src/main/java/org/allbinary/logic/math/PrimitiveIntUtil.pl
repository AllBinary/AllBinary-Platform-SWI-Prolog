% Generated Code Do Not Modify

jclass('JcPrimitiveIntUtil', 'JObject', [], [], [], 'org.allbinary.logic.math', class).

jmethod('JcPrimitiveIntUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcPrimitiveIntUtil', s, jnew, [],
    [ret(alloc('JcPrimitiveIntUtil', jinit_JcPrimitiveIntUtil, [], false))]).

jmethod('JcPrimitiveIntUtil', i, jinit_JcPrimitiveIntUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPrimitiveIntUtil', s, jm_getArrayInstance, [],
    [nop,
        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY))]).

    
jmethod('JcPrimitiveIntUtil', s, jm_getTwoDimensionalArrayInstance, [],
    [nop,
        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY_ARRAY))]).

