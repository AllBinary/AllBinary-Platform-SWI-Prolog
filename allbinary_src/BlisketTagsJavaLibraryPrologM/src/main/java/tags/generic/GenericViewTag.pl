% Generated Code Do Not Modify

jclass('JcGenericViewTag', 'JcTransformTag', [], [f_logUtil_GenericViewTag = null, f_output = null, f_file = null], [], 'tags.generic', class).

jmethod('JcGenericViewTag', s, jclinit, [],
    [nop,
        do(scall('JcTransformTag', jclinit, []))]).

    
jmethod('JcGenericViewTag', s, jnew, [],
    [ret(alloc('JcGenericViewTag', jinit_JcGenericViewTag, [], false))]).

jmethod('JcGenericViewTag', i, jinit_JcGenericViewTag, [],
    [nop,
        do(nv(this, 'JcTransformTag', jinit_JcTransformTag, [])),
        set(fld(this, f_logUtil_GenericViewTag), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
            do(send(fld(this, f_logUtil_GenericViewTag), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcGenericViewTag', i, jm_setOutput, [l_value],
    [nop,
        set(fld(this, f_output), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcInputOutputTypeData', jm_getInstance, []), f_NAME), fld(this, f_output)]))]).

    
jmethod('JcGenericViewTag', i, jm_setFile, [l_value],
    [nop,
        set(fld(this, f_file), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcInputOutputTypeData', jm_getInstance, []), f_FILE), fld(this, f_file)]))]).

