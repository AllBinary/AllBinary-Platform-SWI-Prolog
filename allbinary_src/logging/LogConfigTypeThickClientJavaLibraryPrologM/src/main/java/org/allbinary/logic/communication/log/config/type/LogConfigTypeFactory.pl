% Generated Code Do Not Modify

jclass('JcLogConfigTypeFactory', 'JObject', [], [f_NO_DESCRIPTION = null, f_OS = null, f_FACTORYERROR = null, f_FILE = null, f_FILEERROR = null, f_IDLOGGING = null, f_REPLACE = null, f_REPLACE_INFO = null, f_REPLACEERROR = null], ['instance' = null], 'org.allbinary.logic.communication.log.config.type', class).

jmethod('JcLogConfigTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcLogConfigTypeFactory', 'instance'), new('JcLogConfigTypeFactory', []))]).

    
jmethod('JcLogConfigTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLogConfigTypeFactory', 'instance'))]).

    
jmethod('JcLogConfigTypeFactory', s, jnew, [],
    [ret(alloc('JcLogConfigTypeFactory', jinit_JcLogConfigTypeFactory, [], false))]).

jmethod('JcLogConfigTypeFactory', i, jinit_JcLogConfigTypeFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NO_DESCRIPTION), "No Description"),
        set(fld(this, f_OS), new('JcLogConfigType', ["Operating System", fld(this, f_NO_DESCRIPTION)])),
        set(fld(this, f_FACTORYERROR), new('JcLogConfigType', ["Factory Error", fld(this, f_NO_DESCRIPTION)])),
        set(fld(this, f_FILE), new('JcLogConfigType', ["File", fld(this, f_NO_DESCRIPTION)])),
        set(fld(this, f_FILEERROR), new('JcLogConfigType', ["File Error", fld(this, f_NO_DESCRIPTION)])),
        set(fld(this, f_IDLOGGING), new('JcLogConfigType', ["ID Logging", fld(this, f_NO_DESCRIPTION)])),
        set(fld(this, f_REPLACE), new('JcLogConfigType', ["Replace", fld(this, f_NO_DESCRIPTION)])),
        set(fld(this, f_REPLACE_INFO), new('JcLogConfigType', ["Replace Info", fld(this, f_NO_DESCRIPTION)])),
        set(fld(this, f_REPLACEERROR), new('JcLogConfigType', ["Replace Error", fld(this, f_NO_DESCRIPTION)])),
        do(send(sf('JcLogConfigTypes', 'LOGGING'), jm_add, [fld(this, f_OS)])),
        do(send(sf('JcLogConfigTypes', 'LOGGING'), jm_add, [fld(this, f_FACTORYERROR)]))]).

