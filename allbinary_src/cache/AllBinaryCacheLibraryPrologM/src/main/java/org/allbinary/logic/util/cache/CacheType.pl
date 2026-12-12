% Generated Code Do Not Modify

jclass('JcCacheType', 'JObject', [], [f_vendor = null, f_type = null], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcCacheType', s, jclinit, [],
    [nop]).

    
jmethod('JcCacheType', s, jnew, [l_vendor, l_type],
    [ret(alloc('JcCacheType', jinit_JcCacheType, [l_vendor, l_type], false))]).

jmethod('JcCacheType', i, jinit_JcCacheType, [l_vendor, l_type],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_vendor), l_vendor),
        set(fld(this, f_type), l_type)]).

    
jmethod('JcCacheType', i, jm_getVendor, [],
    [nop,
        ret(fld(this, f_vendor))]).

    
jmethod('JcCacheType', i, jm_getType, [],
    [nop,
        ret(fld(this, f_type))]).

    
jmethod('JcCacheType', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["CacheType: Vendor: "])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getVendor, [])])),
        do(send(l_stringBuffer, jm_append, [" Type: "])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getType, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

