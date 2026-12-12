% Generated Code Do Not Modify

jclass('JcAllBinaryLayerCircularPool', 'JcBaseCircularPool', [], [], [], 'org.allbinary.layer', class).

jmethod('JcAllBinaryLayerCircularPool', s, jclinit, [],
    [nop,
        do(scall('JcBaseCircularPool', jclinit, []))]).

    
jmethod('JcAllBinaryLayerCircularPool', s, jnew, [],
    [ret(alloc('JcAllBinaryLayerCircularPool', jinit_JcAllBinaryLayerCircularPool, [], false))]).

jmethod('JcAllBinaryLayerCircularPool', i, jinit_JcAllBinaryLayerCircularPool, [],
    [nop,
        do(nv(this, 'JcBaseCircularPool', jinit_JcBaseCircularPool, []))]).

    
jmethod('JcAllBinaryLayerCircularPool', i, jm_initAllBinaryLayerCircularPool, [l_allbinaryLayerFactoryInterface, l_total],
    [nop,
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [l_total])),
        set(fld(this, f_OBJECT_ARRAY), newarr([l_total], null)),
        for([local(l_localIndex, 0)], cmp(lt, l_localIndex, l_total), [do(pre(l_localIndex, i, 1))], [
            set(idx(fld(this, f_OBJECT_ARRAY), l_localIndex), send(l_allbinaryLayerFactoryInterface, jm_getInstance, []))])]).

