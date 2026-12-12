% Generated Code Do Not Modify

jclass('JcBaseCircularPool', 'JObject', [], [f_circularIndexUtil = null, f_OBJECT_ARRAY = null], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcBaseCircularPool', s, jclinit, [],
    [nop]).

jmethod('JcBaseCircularPool', s, jnew, [],
    [ret(alloc('JcBaseCircularPool', jinit_JcBaseCircularPool, [], false))]).

jmethod('JcBaseCircularPool', i, jinit_JcBaseCircularPool, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_circularIndexUtil), sf('JcCircularIndexUtil', 'NULL_CIRCULAR_INDEX_UTIL')),
        set(fld(this, f_OBJECT_ARRAY), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT_ARRAY))]).

    
jmethod('JcBaseCircularPool', i, jm_getNextInstance, [],
    [nop,
        local(l_anyType, idx(fld(this, f_OBJECT_ARRAY), send(fld(this, f_circularIndexUtil), jm_getIndex, []))),
        do(send(fld(this, f_circularIndexUtil), jm_next, [])),
        ret(l_anyType)]).

    
jmethod('JcBaseCircularPool', i, jm_init, [l_allBinaryObjectFactoryInterface],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_setIndex, [0])),
        local(l_size, send(fld(this, f_circularIndexUtil), jm_getSize, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_OBJECT_ARRAY), l_index), send(l_allBinaryObjectFactoryInterface, jm_getInstance, []))])]).

    
jmethod('JcBaseCircularPool', i, jm_getInstance, [l_index],
    [nop,
        ret(idx(fld(this, f_OBJECT_ARRAY), l_index))]).

