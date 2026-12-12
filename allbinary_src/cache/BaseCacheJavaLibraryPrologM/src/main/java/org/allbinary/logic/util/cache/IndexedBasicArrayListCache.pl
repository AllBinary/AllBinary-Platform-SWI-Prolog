% Generated Code Do Not Modify

jclass('JcIndexedBasicArrayListCache', 'JcBaseBasicArrayListCache', ['JcCacheInterface'], [f_commonStrings = null, f_size = 0, f_index = 0], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcIndexedBasicArrayListCache', s, jclinit, [],
    [nop,
        do(scall('JcBaseBasicArrayListCache', jclinit, []))]).

    
jmethod('JcIndexedBasicArrayListCache', s, jm_createCache, [l_size],
    [nop,
        local(l_indexedBasicArrayListCache, new('JcIndexedBasicArrayListCache', [])),
        do(send(l_indexedBasicArrayListCache, jm_init, [l_size])),
        ret(l_indexedBasicArrayListCache)]).

    
jmethod('JcIndexedBasicArrayListCache', s, jnew, [],
    [ret(alloc('JcIndexedBasicArrayListCache', jinit_JcIndexedBasicArrayListCache, [], false))]).

jmethod('JcIndexedBasicArrayListCache', i, jinit_JcIndexedBasicArrayListCache, [],
    [nop,
        do(nv(this, 'JcBaseBasicArrayListCache', jinit_JcBaseBasicArrayListCache, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_size), 0),
        set(fld(this, f_index), 0)]).

    
jmethod('JcIndexedBasicArrayListCache', i, jm_init, [l_size],
    [nop,
        if(cmp(lt, fld(this, f_size), l_size), [
            do(send(fld(this, f_list), jm_ensureCapacity, [l_size])),
            for([local(l_index, bin(i, sub, l_size, 1))], cmp(ge, l_index, fld(this, f_size)), [do(pre(l_index, i, -1))], [
                do(send(this, jm_addDefault, []))]),
            set(fld(this, f_size), l_size)], [])]).

    
jmethod('JcIndexedBasicArrayListCache', i, jm_getAt, [l_index],
    [nop,
        ret(idx(fld(fld(this, f_list), f_objectArray), l_index))]).

    
jmethod('JcIndexedBasicArrayListCache', i, jm_addDefault, [],
    [nop]).

    
jmethod('JcIndexedBasicArrayListCache', i, jm_addObject, [l_anyType],
    [nop,
        do(send(fld(this, f_list), jm_add, [l_anyType]))]).

    
jmethod('JcIndexedBasicArrayListCache', i, jm_add, [l_cacheableInterface],
    [nop,
        do(send(fld(this, f_list), jm_add, [l_cacheableInterface]))]).

    
jmethod('JcIndexedBasicArrayListCache', i, jm_addArray, [l_cacheableInterfaces],
    [nop,
        throw(new('JcException', ["No Imple"]))]).

    
jmethod('JcIndexedBasicArrayListCache', i, jm_clear, [],
    [nop,
        set(fld(this, f_index), 0)]).

