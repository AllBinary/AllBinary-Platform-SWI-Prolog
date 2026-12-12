% Generated Code Do Not Modify

jclass('JcAbstractArrayListPool', 'JObject', ['JcPoolInterface'], [f_commonStrings = null, f_buffers = null, f_cacheableInterfaceFactoryInterface = null], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcAbstractArrayListPool', s, jclinit, [],
    [nop]).

    
jmethod('JcAbstractArrayListPool', s, jnew, [l_cacheableInterfaceFactoryInterface],
    [ret(alloc('JcAbstractArrayListPool', jinit_JcAbstractArrayListPool, [l_cacheableInterfaceFactoryInterface], false))]).

jmethod('JcAbstractArrayListPool', i, jinit_JcAbstractArrayListPool, [l_cacheableInterfaceFactoryInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_buffers), new('JcBasicArrayListD', [])),
        set(fld(this, f_cacheableInterfaceFactoryInterface), l_cacheableInterfaceFactoryInterface)]).

    
jmethod('JcAbstractArrayListPool', i, jm_clear, [],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcAbstractArrayListPool', i, jm_remove, [l_key],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcAbstractArrayListPool', i, jm_add, [l_cacheableInterface],
    [nop,
        do(send(fld(this, f_buffers), jm_add, [l_cacheableInterface]))]).

    
jmethod('JcAbstractArrayListPool', i, jm_addArray, [l_cacheableInterfaces],
    [nop,
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_cacheableInterfaces)), [do(pre(l_index, i, 1))], [
            do(send(fld(this, f_buffers), jm_add, [idx(l_cacheableInterfaces, l_index)]))])]).

