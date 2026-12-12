% Generated Code Do Not Modify

jclass('JcDebugFactory', 'JObject', [], [], [], 'org.allbinary.debug', class).

jmethod('JcDebugFactory', s, jclinit, [],
    [nop]).

jmethod('JcDebugFactory', s, jnew, [],
    [ret(alloc('JcDebugFactory', jinit_JcDebugFactory, [], false))]).

jmethod('JcDebugFactory', i, jinit_JcDebugFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDebugFactory', s, jm_getInstance, [],
    [nop,
        ret(scall('JcNoDebug', jm_getInstance, []))]).

