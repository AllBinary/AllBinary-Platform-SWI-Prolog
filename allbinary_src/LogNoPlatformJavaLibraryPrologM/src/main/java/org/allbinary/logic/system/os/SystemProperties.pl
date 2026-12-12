% Generated Code Do Not Modify

jclass('JcSystemProperties', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.system.os', class).

jmethod('JcSystemProperties', s, jclinit, [],
    [nop,
        set(sf('JcSystemProperties', 'instance'), new('JcSystemProperties', []))]).

    
jmethod('JcSystemProperties', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSystemProperties', 'instance'))]).

    
jmethod('JcSystemProperties', s, jnew, [],
    [ret(alloc('JcSystemProperties', jinit_JcSystemProperties, [], false))]).

jmethod('JcSystemProperties', i, jinit_JcSystemProperties, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSystemProperties', i, jm_getName, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcSystemProperties', i, jm_getArch, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcSystemProperties', i, jm_getVersion, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcSystemProperties', i, jm_getUserHomePath, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

