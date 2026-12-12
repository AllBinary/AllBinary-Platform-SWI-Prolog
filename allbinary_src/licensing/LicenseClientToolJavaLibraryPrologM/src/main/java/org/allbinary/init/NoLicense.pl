% Generated Code Do Not Modify

jclass('JcNoLicense', 'JObject', [], [], [], 'org.allbinary.init', class).

jmethod('JcNoLicense', s, jclinit, [],
    [nop]).

    
jmethod('JcNoLicense', s, jnew, [],
    [ret(alloc('JcNoLicense', jinit_JcNoLicense, [], false))]).

jmethod('JcNoLicense', i, jinit_JcNoLicense, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNoLicense', s, jm_init, [l_classLoader, l_pathString],
    [nop,
        do(scall('JcGlobals', jm_init, [l_classLoader, l_pathString]))]).

