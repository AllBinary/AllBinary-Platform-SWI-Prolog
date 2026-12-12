% Generated Code Do Not Modify

jclass('JcAndroidUtil', 'JObject', [], [], ['NULL_ACTIVITY' = null, 'version' = 0], 'org.allbinary', class).

jmethod('JcAndroidUtil', s, jclinit, [],
    [nop,
        set(sf('JcAndroidUtil', 'NULL_ACTIVITY'), new('JcActivity', [])),
        set(sf('JcAndroidUtil', 'version'), scall('JcInteger', jm_parseInt, [fld(sf('JcBuild', 'VERSION'), f_SDK)]))]).

jmethod('JcAndroidUtil', s, jnew, [],
    [ret(alloc('JcAndroidUtil', jinit_JcAndroidUtil, [], false))]).

jmethod('JcAndroidUtil', i, jinit_JcAndroidUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAndroidUtil', s, jm_isMemoryRestrictive, [],
    [nop,
        if(cmp(lt, sf('JcAndroidUtil', 'version'), 30), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcAndroidUtil', s, jm_isAndroid, [],
    [nop,
        ret(true)]).

