% Generated Code Do Not Modify

jclass('JcLogConfigTypeData', 'JObject', [], [f_NAME = null, f_DESCRIPTION = null], ['instance' = null], 'org.allbinary.logic.communication.log.config.type', class).

jmethod('JcLogConfigTypeData', s, jclinit, [],
    [nop,
        set(sf('JcLogConfigTypeData', 'instance'), new('JcLogConfigTypeData', []))]).

    
jmethod('JcLogConfigTypeData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLogConfigTypeData', 'instance'))]).

    
jmethod('JcLogConfigTypeData', s, jnew, [],
    [ret(alloc('JcLogConfigTypeData', jinit_JcLogConfigTypeData, [], false))]).

jmethod('JcLogConfigTypeData', i, jinit_JcLogConfigTypeData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "LOG_CONFIG_TYPE_NAME"),
        set(fld(this, f_DESCRIPTION), "LOG_CONFIG_TYPE_DESCRIPTION")]).

