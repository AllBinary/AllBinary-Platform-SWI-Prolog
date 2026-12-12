% Generated Code Do Not Modify

jclass('JcBasicArrayListCacheable', 'JcBasicArrayListD', ['JcCacheableInterface'], [], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcBasicArrayListCacheable', s, jclinit, [],
    [nop,
        do(scall('JcBasicArrayListD', jclinit, []))]).

jmethod('JcBasicArrayListCacheable', s, jnew, [],
    [ret(alloc('JcBasicArrayListCacheable', jinit_JcBasicArrayListCacheable, [], false))]).

jmethod('JcBasicArrayListCacheable', i, jinit_JcBasicArrayListCacheable, [],
    [do(nv(this, 'JcBasicArrayListD', jinit_JcBasicArrayListD, []))]).

    
jmethod('JcBasicArrayListCacheable', i, jm_getKey, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

