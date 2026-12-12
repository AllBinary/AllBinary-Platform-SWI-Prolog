% Generated Code Do Not Modify

jclass('JcMemory', 'JObject', [], [], [], 'org.allbinary.system', class).

jmethod('JcMemory', s, jclinit, [],
    [nop]).

jmethod('JcMemory', s, jnew, [],
    [ret(alloc('JcMemory', jinit_JcMemory, [], false))]).

jmethod('JcMemory', i, jinit_JcMemory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMemory', s, jm_getInfo, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Memory: Free: "])),
        do(send(l_stringBuffer, jm_appendlong, [send(scall('JcRuntime', jm_getRuntime, []), jm_freeMemory, [])])),
        do(send(l_stringBuffer, jm_append, [" Max: "])),
        do(send(l_stringBuffer, jm_appendlong, [send(scall('JcRuntime', jm_getRuntime, []), jm_maxMemory, [])])),
        do(send(l_stringBuffer, jm_append, [" Total: "])),
        do(send(l_stringBuffer, jm_appendlong, [send(scall('JcRuntime', jm_getRuntime, []), jm_totalMemory, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

