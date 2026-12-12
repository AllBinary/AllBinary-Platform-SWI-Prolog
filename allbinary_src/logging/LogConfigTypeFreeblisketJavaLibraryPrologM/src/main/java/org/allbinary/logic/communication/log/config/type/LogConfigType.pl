% Generated Code Do Not Modify

jclass('JcLogConfigType', 'JObject', [], [f_logUtil = null, f_name = null, f_description = null], ['availableLogConfigTypes' = null], 'org.allbinary.logic.communication.log.config.type', class).

jmethod('JcLogConfigType', s, jclinit, [],
    [nop,
        set(sf('JcLogConfigType', 'availableLogConfigTypes'), new('JcBasicArrayListD', []))]).

    
jmethod('JcLogConfigType', s, jnew, [l_name, l_description],
    [ret(alloc('JcLogConfigType', jinit_JcLogConfigType, [l_name, l_description], false))]).

jmethod('JcLogConfigType', i, jinit_JcLogConfigType, [l_name, l_description],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_name), l_name),
        set(fld(this, f_description), l_description),
        do(send(sf('JcLogConfigType', 'availableLogConfigTypes'), jm_add, [this]))]).

    
jmethod('JcLogConfigType', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcLogConfigType', i, jm_getDescription, [],
    [nop,
        ret(fld(this, f_description))]).

    
jmethod('JcLogConfigType', i, jm_setName, [l_value],
    [nop,
        set(fld(this, f_name), l_value)]).

    
jmethod('JcLogConfigType', i, jm_setDescription, [l_value],
    [nop,
        set(fld(this, f_description), l_value)]).

