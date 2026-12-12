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
        local(l_maxUtilizedMemoryAvailable, send(scall('JcRuntime', jm_getRuntime, []), jm_maxMemory, [])),
        local(l_memoryUsed, send(scall('JcRuntime', jm_getRuntime, []), jm_totalMemory, [])),
        do(send(l_stringBuffer, jm_append, ["APK Memory: Available: "])),
        do(send(l_stringBuffer, jm_appendlong, [l_maxUtilizedMemoryAvailable])),
        do(send(l_stringBuffer, jm_append, ["/"])),
        do(send(l_stringBuffer, jm_appendlong, [send(scall('JcRuntime', jm_getRuntime, []), jm_maxMemory, [])])),
        do(send(l_stringBuffer, jm_append, [" Used: "])),
        do(send(l_stringBuffer, jm_appendlong, [l_memoryUsed])),
        do(send(l_stringBuffer, jm_append, [" Free: "])),
        do(send(l_stringBuffer, jm_appendlong, [bin(l, sub, l_maxUtilizedMemoryAvailable, l_memoryUsed)])),
        do(send(l_stringBuffer, jm_append, ["/"])),
        do(send(l_stringBuffer, jm_appendlong, [bin(l, sub, send(scall('JcRuntime', jm_getRuntime, []), jm_maxMemory, []), l_memoryUsed)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

