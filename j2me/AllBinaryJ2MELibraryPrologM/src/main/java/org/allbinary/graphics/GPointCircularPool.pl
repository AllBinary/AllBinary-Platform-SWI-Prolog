% Generated Code Do Not Modify

jclass('JcGPointCircularPool', 'JcBaseCircularPool', [], [], [], 'org.allbinary.graphics', class).

jmethod('JcGPointCircularPool', s, jclinit, [],
    [nop,
        do(scall('JcBaseCircularPool', jclinit, []))]).

    
jmethod('JcGPointCircularPool', s, jnew, [l_size],
    [ret(alloc('JcGPointCircularPool', jinit_JcGPointCircularPool, [l_size], false))]).

jmethod('JcGPointCircularPool', i, jinit_JcGPointCircularPool, [l_size],
    [nop,
        do(nv(this, 'JcBaseCircularPool', jinit_JcBaseCircularPool, [])),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [l_size])),
        set(fld(this, f_OBJECT_ARRAY), newarr([l_size], null)),
        for([local(l_index, bin(i, sub, l_size, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(idx(fld(this, f_OBJECT_ARRAY), l_index), scall('JcCustomGPoint', jm_getInstance3, [0, 0]))])]).

