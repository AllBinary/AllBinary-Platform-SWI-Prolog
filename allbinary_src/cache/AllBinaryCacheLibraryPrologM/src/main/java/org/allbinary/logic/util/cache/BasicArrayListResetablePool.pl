% Generated Code Do Not Modify

jclass('JcBasicArrayListResetablePool', 'JcAbstractArrayListPool', [], [], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcBasicArrayListResetablePool', s, jclinit, [],
    [nop,
        do(scall('JcAbstractArrayListPool', jclinit, []))]).

    
jmethod('JcBasicArrayListResetablePool', s, jnew, [l_cacheableInterfaceFactoryInterface],
    [ret(alloc('JcBasicArrayListResetablePool', jinit_JcBasicArrayListResetablePool, [l_cacheableInterfaceFactoryInterface], false))]).

jmethod('JcBasicArrayListResetablePool', i, jinit_JcBasicArrayListResetablePool, [l_cacheableInterfaceFactoryInterface],
    [nop,
        do(nv(this, 'JcAbstractArrayListPool', jinit_JcAbstractArrayListPool, [l_cacheableInterfaceFactoryInterface]))]).

    
jmethod('JcBasicArrayListResetablePool', i, jm_clear, [],
    [nop]).

    
jmethod('JcBasicArrayListResetablePool', i, jm_remove, [l_key],
    [nop,
        local(l_size, send(fld(this, f_buffers), jm_size, [])),
        if(cmp(gt, l_size, 0), [
            ret(send(fld(this, f_buffers), jm_removeAt, [bin(i, sub, l_size, 1)]))], [
            ret(send(fld(this, f_cacheableInterfaceFactoryInterface), jm_getInstance, [l_key]))])]).

