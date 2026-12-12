% Generated Code Do Not Modify

jclass('JcBaseBasicArrayListCache', 'JObject', [], [f_list = null], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcBaseBasicArrayListCache', s, jclinit, [],
    [nop]).

jmethod('JcBaseBasicArrayListCache', s, jnew, [],
    [ret(alloc('JcBaseBasicArrayListCache', jinit_JcBaseBasicArrayListCache, [], false))]).

jmethod('JcBaseBasicArrayListCache', i, jinit_JcBaseBasicArrayListCache, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcBaseBasicArrayListCache', i, jm_log, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["S: "])),
        do(send(l_stringBuffer, jm_appendint, [send(fld(this, f_list), jm_size, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

