% Generated Code Do Not Modify

jclass('JcTransformInfoTag', 'JcModifyTag', [], [f_logUtil_TransformInfoTag = null, f_name = null, f_storeName = null, f_objectFile = null, f_anyType = null, f_objectConfigFile = null, f_objectConfig = null, f_templateFile = null, f_template = null, f_dataFile = null, f_data = null, f_type = null], [], 'tags.transform.info', class).

jmethod('JcTransformInfoTag', s, jclinit, [],
    [nop,
        do(scall('JcModifyTag', jclinit, []))]).

    
jmethod('JcTransformInfoTag', s, jnew, [],
    [ret(alloc('JcTransformInfoTag', jinit_JcTransformInfoTag, [], false))]).

jmethod('JcTransformInfoTag', i, jinit_JcTransformInfoTag, [],
    [nop,
        do(nv(this, 'JcModifyTag', jinit_JcModifyTag, [new('JcTransformInfoRequestHelperFactory', [])])),
        set(fld(this, f_logUtil_TransformInfoTag), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTransformInfoTag', s, jnew, [l_tagHelperFactoryInterface],
    [ret(alloc('JcTransformInfoTag', jinit_JcTransformInfoTag, [l_tagHelperFactoryInterface], false))]).

jmethod('JcTransformInfoTag', i, jinit_JcTransformInfoTag, [l_tagHelperFactoryInterface],
    [nop,
        do(nv(this, 'JcModifyTag', jinit_JcModifyTag, [l_tagHelperFactoryInterface])),
        set(fld(this, f_logUtil_TransformInfoTag), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTransformInfoTag', i, jm_setName, [l_value],
    [nop,
        set(fld(this, f_name), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_NAME), fld(this, f_name)]))]).

    
jmethod('JcTransformInfoTag', i, jm_setStoreName, [l_value],
    [nop,
        set(fld(this, f_storeName), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), fld(this, f_storeName)]))]).

    
jmethod('JcTransformInfoTag', i, jm_setObjectFile, [l_value],
    [nop,
        set(fld(this, f_objectFile), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_OBJECTFILENAME), fld(this, f_objectFile)]))]).

    
jmethod('JcTransformInfoTag', i, jm_setObject, [l_value],
    [nop,
        set(fld(this, f_anyType), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_OBJECT), fld(this, f_anyType)]))]).

    
jmethod('JcTransformInfoTag', i, jm_setTemplateFile, [l_value],
    [nop,
        set(fld(this, f_templateFile), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_TEMPLATEFILENAME), fld(this, f_templateFile)]))]).

    
jmethod('JcTransformInfoTag', i, jm_setTemplate, [l_value],
    [nop,
        set(fld(this, f_template), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_TEMPLATE), fld(this, f_template)]))]).

    
jmethod('JcTransformInfoTag', i, jm_setDataFile, [l_value],
    [nop,
        set(fld(this, f_dataFile), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_DATAFILENAME), fld(this, f_dataFile)]))]).

    
jmethod('JcTransformInfoTag', i, jm_setData, [l_value],
    [nop,
        set(fld(this, f_data), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_DATA), fld(this, f_data)]))]).

    
jmethod('JcTransformInfoTag', i, jm_setObjectConfigFile, [l_value],
    [nop,
        set(fld(this, f_objectConfigFile), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_OBJECTCONFIGFILENAME), fld(this, f_objectConfigFile)]))]).

    
jmethod('JcTransformInfoTag', i, jm_setObjectConfig, [l_value],
    [nop,
        set(fld(this, f_objectConfig), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_OBJECTCONFIG), fld(this, f_objectConfig)]))]).

    
jmethod('JcTransformInfoTag', i, jm_setType, [l_value],
    [nop,
        set(fld(this, f_type), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcOutputTypeData', jm_getInstance, []), f_NAME), fld(this, f_type)])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
            do(send(fld(this, f_logUtil_TransformInfoTag), jm_putF, [cat(str("TransformInfoTag type set: "), str(fld(this, f_type))), this, "setType"]))], [])]).

    
jmethod('JcTransformInfoTag', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcTransformInfoTag', i, jm_getObjectFile, [],
    [nop,
        ret(fld(this, f_objectFile))]).

    
jmethod('JcTransformInfoTag', i, jm_doStartTag, [],
    [nop,
        try([
            ret(sup(this, 'JcModifyTag', jm_doStartTag, []))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcModifyTag', 'SKIP_BODY'))])], none)]).

