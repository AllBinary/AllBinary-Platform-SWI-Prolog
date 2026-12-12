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
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

