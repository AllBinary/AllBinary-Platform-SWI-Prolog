% Generated Code Do Not Modify

jclass('JcCacheTypeFactory', 'JObject', [], [f_NO_CACHE = null, f_CACHE = null, f_SET = null, f_CACHE_VECTOR = null], ['instance' = null], 'org.allbinary.logic.util.cache', class).

jmethod('JcCacheTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcCacheTypeFactory', 'instance'), new('JcCacheTypeFactory', []))]).

jmethod('JcCacheTypeFactory', s, jnew, [],
    [ret(alloc('JcCacheTypeFactory', jinit_JcCacheTypeFactory, [], false))]).

jmethod('JcCacheTypeFactory', i, jinit_JcCacheTypeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NO_CACHE), new('JcCacheType', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        set(fld(this, f_CACHE), new('JcCacheType', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        set(fld(this, f_SET), new('JcCacheType', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), "Set"])),
        set(fld(this, f_CACHE_VECTOR), new('JcCacheType', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcCacheTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCacheTypeFactory', 'instance'))]).

