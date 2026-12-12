% Generated Code Do Not Modify

jclass('JcAllBinaryEventCircularPool', 'JcBaseCircularPool', [], [], [], 'org.allbinary.logic.util.event', class).

jmethod('JcAllBinaryEventCircularPool', s, jclinit, [],
    [nop,
        do(scall('JcBaseCircularPool', jclinit, []))]).

    
jmethod('JcAllBinaryEventCircularPool', s, jnew, [l_max],
    [ret(alloc('JcAllBinaryEventCircularPool', jinit_JcAllBinaryEventCircularPool, [l_max], false))]).

jmethod('JcAllBinaryEventCircularPool', i, jinit_JcAllBinaryEventCircularPool, [l_max],
    [nop,
        do(nv(this, 'JcBaseCircularPool', jinit_JcBaseCircularPool, [])),
        set(fld(this, f_OBJECT_ARRAY), newarr([l_max], null)),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [l_max]))]).

    
jmethod('JcAllBinaryEventCircularPool', i, jm_initAllBinaryEventCircularPool, [l_allBinaryEventObjectFactoryInterface],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_setIndex, [0])),
        local(l_size, send(fld(this, f_circularIndexUtil), jm_getSize, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_OBJECT_ARRAY), l_index), send(l_allBinaryEventObjectFactoryInterface, jm_getInstance, []))])]).

