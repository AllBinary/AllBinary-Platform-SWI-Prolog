% Generated Code Do Not Modify

jclass('JcAndroidInfoFactory', 'JObject', [], [f_version = 0], ['instance' = null], 'org.allbinary.android', class).

jmethod('JcAndroidInfoFactory', s, jclinit, [],
    [nop,
        set(sf('JcAndroidInfoFactory', 'instance'), new('JcAndroidInfoFactory', []))]).

jmethod('JcAndroidInfoFactory', s, jnew, [],
    [ret(alloc('JcAndroidInfoFactory', jinit_JcAndroidInfoFactory, [], false))]).

jmethod('JcAndroidInfoFactory', i, jinit_JcAndroidInfoFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_version), scall('JcInteger', jm_parseInt, [fld(sf('JcBuild', 'VERSION'), f_SDK)]))]).

    
jmethod('JcAndroidInfoFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAndroidInfoFactory', 'instance'))]).

    
jmethod('JcAndroidInfoFactory', i, jm_getVersion, [],
    [nop,
        ret(fld(this, f_version))]).

