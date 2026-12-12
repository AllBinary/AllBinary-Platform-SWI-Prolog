% Generated Code Do Not Modify

jclass('JcAbIOSystem', 'JObject', [], [f_type = null], ['instance' = null], 'org.allbinary.logic.io', class).

jmethod('JcAbIOSystem', s, jclinit, [],
    [nop,
        set(sf('JcAbIOSystem', 'instance'), new('JcAbIOSystem', []))]).

jmethod('JcAbIOSystem', s, jnew, [],
    [ret(alloc('JcAbIOSystem', jinit_JcAbIOSystem, [], false))]).

jmethod('JcAbIOSystem', i, jinit_JcAbIOSystem, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_type), "java.io")]).

    
jmethod('JcAbIOSystem', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbIOSystem', 'instance'))]).

    
jmethod('JcAbIOSystem', i, jm_getType, [],
    [nop,
        ret(fld(this, f_type))]).

    
jmethod('JcAbIOSystem', i, jm_isType, [l_type],
    [nop,
        if(eq(send(fld(this, f_type), jm_compareTo, [l_type]), 0), [
            ret(true)], [
            ret(false)])]).

