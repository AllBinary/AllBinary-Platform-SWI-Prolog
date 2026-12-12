% Generated Code Do Not Modify

jclass('JcLogConfigData', 'JObject', [], [f_NAME = null, f_DESCRIPTION = null, f_FILE = null], ['instance' = null], 'org.allbinary.logic.communication.log.config', class).

jmethod('JcLogConfigData', s, jclinit, [],
    [nop,
        set(sf('JcLogConfigData', 'instance'), new('JcLogConfigData', []))]).

    
jmethod('JcLogConfigData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLogConfigData', 'instance'))]).

    
jmethod('JcLogConfigData', s, jnew, [],
    [ret(alloc('JcLogConfigData', jinit_JcLogConfigData, [], false))]).

jmethod('JcLogConfigData', i, jinit_JcLogConfigData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "LOG_CONFIG_NAME"),
        set(fld(this, f_DESCRIPTION), "LOG_CONFIG_DESCRIPTION"),
        set(fld(this, f_FILE), "LOG_CONFIG_FILE")]).

