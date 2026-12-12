% Generated Code Do Not Modify

jclass('JcLogConfigTypesData', 'JObject', [], [f_NAME = null, f_DESCRIPTION = null], ['instance' = null], 'org.allbinary.logic.communication.log.config.type', class).

jmethod('JcLogConfigTypesData', s, jclinit, [],
    [nop,
        set(sf('JcLogConfigTypesData', 'instance'), new('JcLogConfigTypesData', []))]).

jmethod('JcLogConfigTypesData', s, jnew, [],
    [ret(alloc('JcLogConfigTypesData', jinit_JcLogConfigTypesData, [], false))]).

jmethod('JcLogConfigTypesData', i, jinit_JcLogConfigTypesData, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "LOG_CONFIG_TYPES_NAME"),
        set(fld(this, f_DESCRIPTION), "LOG_CONFIG_TYPES_DESCRIPTION")]).

    
jmethod('JcLogConfigTypesData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLogConfigTypesData', 'instance'))]).

