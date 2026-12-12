% Generated Code Do Not Modify

jclass('JcLogConfigsData', 'JObject', [], [f_NAME = null], ['instance' = null], 'org.allbinary.logic.communication.log.config', class).

jmethod('JcLogConfigsData', s, jclinit, [],
    [nop,
        set(sf('JcLogConfigsData', 'instance'), new('JcLogConfigsData', []))]).

jmethod('JcLogConfigsData', s, jnew, [],
    [ret(alloc('JcLogConfigsData', jinit_JcLogConfigsData, [], false))]).

jmethod('JcLogConfigsData', i, jinit_JcLogConfigsData, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "LOG_CONFIGS_NAME")]).

    
jmethod('JcLogConfigsData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLogConfigsData', 'instance'))]).

