% Generated Code Do Not Modify

jclass('JcAbPathUtil', 'JObject', [], [f_NO_ABPATH = null], ['instance' = null], 'org.allbinary.logic.io.path', class).

jmethod('JcAbPathUtil', s, jclinit, [],
    [nop,
        set(sf('JcAbPathUtil', 'instance'), new('JcAbPathUtil', []))]).

jmethod('JcAbPathUtil', s, jnew, [],
    [ret(alloc('JcAbPathUtil', jinit_JcAbPathUtil, [], false))]).

jmethod('JcAbPathUtil', i, jinit_JcAbPathUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NO_ABPATH), scall('JcAbPath', jm_createAbPath, []))]).

    
jmethod('JcAbPathUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbPathUtil', 'instance'))]).

