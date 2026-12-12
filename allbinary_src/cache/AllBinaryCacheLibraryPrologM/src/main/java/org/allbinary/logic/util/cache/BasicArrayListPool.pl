% Generated Code Do Not Modify

jclass('JcBasicArrayListPool', 'JcAbstractArrayListPool', [], [], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcBasicArrayListPool', s, jclinit, [],
    [nop,
        do(scall('JcAbstractArrayListPool', jclinit, []))]).

    
jmethod('JcBasicArrayListPool', s, jnew, [l_cacheableInterfaceFactoryInterface],
    [ret(alloc('JcBasicArrayListPool', jinit_JcBasicArrayListPool, [l_cacheableInterfaceFactoryInterface], false))]).

jmethod('JcBasicArrayListPool', i, jinit_JcBasicArrayListPool, [l_cacheableInterfaceFactoryInterface],
    [nop,
        do(nv(this, 'JcAbstractArrayListPool', jinit_JcAbstractArrayListPool, [l_cacheableInterfaceFactoryInterface]))]).

    
jmethod('JcBasicArrayListPool', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_buffers), jm_clear, []))]).

    
jmethod('JcBasicArrayListPool', i, jm_remove, [l_key],
    [nop,
        local(l_size, send(fld(this, f_buffers), jm_size, [])),
        if(cmp(gt, l_size, 0), [
            ret(send(fld(this, f_buffers), jm_removeAt, [bin(i, sub, l_size, 1)]))], [
            ret(send(fld(this, f_cacheableInterfaceFactoryInterface), jm_getInstance, [l_key]))])]).

    
jmethod('JcBasicArrayListPool', i, jm_addAll, [l_usedList],
    [nop,
        for([local(l_index, send(l_usedList, jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            local(l_anyType, idx(fld(l_usedList, f_objectArray), l_index)),
            do(send(this, jm_add, [l_anyType]))]),
        do(send(l_usedList, jm_clear, []))]).

    
jmethod('JcBasicArrayListPool', i, jm_releaseUsedBackToPool, [l_usedList],
    [nop,
        for([local(l_index, send(l_usedList, jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            local(l_list, idx(fld(l_usedList, f_objectArray), l_index)),
            if(eq(send(l_list, jm_size, []), 0), [
                do(send(l_usedList, jm_removeAt, [l_index])),
                do(send(this, jm_add, [l_list]))], [])])]).

