% Generated Code Do Not Modify

jclass('JcProperties', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_propertiesHashMap = null], [], 'workflows.template.data', class).

jmethod('JcProperties', s, jclinit, [],
    [nop]).

    
jmethod('JcProperties', s, jnew, [],
    [ret(alloc('JcProperties', jinit_JcProperties, [], false))]).

jmethod('JcProperties', i, jinit_JcProperties, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
            do(send(fld(this, f_logUtil), jm_putF, ["Start/Tag", this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        set(fld(this, f_propertiesHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, []))]).

    
jmethod('JcProperties', i, jm_getPropertiesHashMap, [],
    [nop,
        ret(fld(this, f_propertiesHashMap))]).

    
jmethod('JcProperties', i, jm_doEndTag, [],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
            do(send(fld(this, f_logUtil), jm_putF, ["Tag Ended", this, "doEndTag"]))], []),
        set(fld(this, f_propertiesHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        ret(sf('JcTagSupport', 'EVAL_PAGE'))]).

