% Generated Code Do Not Modify

jclass('JcInit', 'JObject', ['JcInitInterface'], [f_commonStrings = null], [], 'org.allbinary.init', class).

jmethod('JcInit', s, jclinit, [],
    [nop]).

jmethod('JcInit', s, jnew, [],
    [ret(alloc('JcInit', jinit_JcInit, [], false))]).

jmethod('JcInit', i, jinit_JcInit, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcInit', i, jm_init, [],
    [nop]).

