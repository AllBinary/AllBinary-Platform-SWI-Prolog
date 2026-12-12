% Generated Code Do Not Modify

jclass('JcPropertiesTag', 'JcCommandTag', [], [f_logUtil = null, f_propertiesHashMap = null], [], 'tags', class).

jmethod('JcPropertiesTag', s, jclinit, [],
    [nop,
        do(scall('JcCommandTag', jclinit, []))]).

    
jmethod('JcPropertiesTag', s, jnew, [],
    [ret(alloc('JcPropertiesTag', jinit_JcPropertiesTag, [], false))]).

jmethod('JcPropertiesTag', i, jinit_JcPropertiesTag, [],
    [nop,
        do(nv(this, 'JcCommandTag', jinit_JcCommandTag, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        set(fld(this, f_propertiesHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, []))]).

    
jmethod('JcPropertiesTag', i, jm_getPropertiesHashMap, [],
    [nop,
        ret(fld(this, f_propertiesHashMap))]).

    
jmethod('JcPropertiesTag', i, jm_doEndTag, [],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
            do(send(fld(this, f_logUtil), jm_putF, ["Tag Ended", this, "doEndTag"]))], []),
        set(fld(this, f_propertiesHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        ret(sf('JcCommandTag', 'EVAL_PAGE'))]).

