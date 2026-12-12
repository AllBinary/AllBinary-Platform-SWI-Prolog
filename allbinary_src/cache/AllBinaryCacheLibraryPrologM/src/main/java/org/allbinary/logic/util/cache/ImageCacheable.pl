% Generated Code Do Not Modify

jclass('JcImageCacheable', 'JObject', [], [f_name = null], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcImageCacheable', s, jclinit, [],
    [nop]).

    
jmethod('JcImageCacheable', s, jnew, [l_name, l_anyType],
    [ret(alloc('JcImageCacheable', jinit_JcImageCacheable, [l_name, l_anyType], false))]).

jmethod('JcImageCacheable', i, jinit_JcImageCacheable, [l_name, l_anyType],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcImageCacheable', i, jm_getKey, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcImageCacheable', i, jm_toString, [],
    [nop,
        ret(fld(this, f_name))]).

