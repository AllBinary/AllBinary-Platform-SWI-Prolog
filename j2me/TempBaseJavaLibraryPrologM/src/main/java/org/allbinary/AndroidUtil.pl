% Generated Code Do Not Modify

jclass('JcAndroidUtil', 'JObject', [], [], [], 'org.allbinary', class).

jmethod('JcAndroidUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcAndroidUtil', s, jnew, [],
    [ret(alloc('JcAndroidUtil', jinit_JcAndroidUtil, [], false))]).

jmethod('JcAndroidUtil', i, jinit_JcAndroidUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAndroidUtil', s, jm_isMemoryRestrictive, [],
    [nop,
        ret(false)]).

    
jmethod('JcAndroidUtil', s, jm_isAndroid, [],
    [nop,
        ret(false)]).

