% Generated Code Do Not Modify

jclass('JcTransformInfoHttp', 'JcTransformInfo', ['JcTransformInfoHttpInterface'], [f_logUtil_TransformInfoHttp = null, f_abContext = null], [], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfoHttp', s, jclinit, [],
    [nop,
        do(scall('JcTransformInfo', jclinit, []))]).

    
jmethod('JcTransformInfoHttp', s, jnew, [l_propertiesHashMap, l_pageContext, l_crud],
    [ret(alloc('JcTransformInfoHttp', jinit_JcTransformInfoHttp, [l_propertiesHashMap, l_pageContext, l_crud], false))]).

jmethod('JcTransformInfoHttp', i, jinit_JcTransformInfoHttp, [l_propertiesHashMap, l_pageContext, l_crud],
    [ret(overload(this, [jinit_JcTransformInfoHttp__1, jinit_JcTransformInfoHttp__2, jinit_JcTransformInfoHttp__3], [['L:JcHashMap', 'L:JcPageContext', 'Z'], ['L:JcHttpServletRequest', 'L:JcHashMap', 'L:JcPageContext'], ['L:JcHashMap', 'L:JcHashMap', 'L:JcPageContext']], [l_propertiesHashMap, l_pageContext, l_crud]))]).

jmethod('JcTransformInfoHttp', i, jinit_JcTransformInfoHttp__1, [l_propertiesHashMap, l_pageContext, l_crud],
    [nop,
        do(nv(this, 'JcTransformInfo', jinit_JcTransformInfo, [])),
        set(fld(this, f_logUtil_TransformInfoHttp), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abContext), new('JcAbContext', [l_propertiesHashMap, l_pageContext])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_TransformInfoHttp), jm_putF, [cat(str("Properties HashMap: "), str(send(l_propertiesHashMap, jm_toString, []))), this, "Constructor(HashMap, PageContext, boolean)"]))], []),
        do(send(this, jm_override, [l_propertiesHashMap]))]).

    
jmethod('JcTransformInfoHttp', i, jinit_JcTransformInfoHttp__2, [l_request, l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTransformInfo', jinit_JcTransformInfo, [])),
        set(fld(this, f_logUtil_TransformInfoHttp), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abContext), new('JcAbContext', [l_propertiesHashMap, l_pageContext])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_TransformInfoHttp), jm_putF, [cat(str("Properties HashMap: "), str(send(l_propertiesHashMap, jm_toString, []))), this, "Constructor(HttpServletRequest, HashMap, PageContext)"]))], []),
        do(send(this, jm_set, [send(new('JcRequestParams', [l_request]), jm_toHashMap, [])])),
        do(send(this, jm_override, [l_propertiesHashMap]))]).

    
jmethod('JcTransformInfoHttp', i, jinit_JcTransformInfoHttp__3, [l_databaseHashMap, l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTransformInfo', jinit_JcTransformInfo, [])),
        set(fld(this, f_logUtil_TransformInfoHttp), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abContext), new('JcAbContext', [l_propertiesHashMap, l_pageContext])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_TransformInfoHttp), jm_putF, [cat(str("Properties HashMap: "), str(send(l_propertiesHashMap, jm_toString, []))), this, "Constructor(HashMap, HashMap, PageContext)"]))], []),
        do(send(this, jm_set, [l_databaseHashMap]))]).

    
jmethod('JcTransformInfoHttp', s, jnew, [l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcTransformInfoHttp', jinit_JcTransformInfoHttp, [l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcTransformInfoHttp', i, jinit_JcTransformInfoHttp, [l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTransformInfo', jinit_JcTransformInfo, [])),
        set(fld(this, f_logUtil_TransformInfoHttp), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abContext), new('JcAbContext', [l_propertiesHashMap, l_pageContext])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_TransformInfoHttp), jm_putF, [cat(str("Properties HashMap: "), str(send(l_propertiesHashMap, jm_toString, []))), this, "Constructor(HashMap, PageContext)"]))], []),
        do(send(this, jm_set, [l_propertiesHashMap]))]).

    
jmethod('JcTransformInfoHttp', s, jnew, [l_parentViewOfThisTransformInfoInterface],
    [ret(alloc('JcTransformInfoHttp', jinit_JcTransformInfoHttp, [l_parentViewOfThisTransformInfoInterface], false))]).

jmethod('JcTransformInfoHttp', i, jinit_JcTransformInfoHttp, [l_parentViewOfThisTransformInfoInterface],
    [nop,
        do(nv(this, 'JcTransformInfo', jinit_JcTransformInfo, [])),
        set(fld(this, f_logUtil_TransformInfoHttp), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abContext), new('JcAbContext', [send(l_parentViewOfThisTransformInfoInterface, jm_getPropertiesHashMap, []), send(l_parentViewOfThisTransformInfoInterface, jm_getPageContext, [])]))]).

    
jmethod('JcTransformInfoHttp', i, jm_set, [l_hashMap],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_TransformInfoHttp), jm_putF, [cat(str("Properties HashMap: "), str(send(l_hashMap, jm_toString, []))), this, "set()"]))], []),
        local(l_transformInfoData, scall('JcTransformInfoData', jm_getInstance, [])),
        do(send(this, jm_setName, [send(l_hashMap, jm_get, [fld(l_transformInfoData, f_NAME)])])),
        do(send(this, jm_setStoreName, [send(l_hashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])])),
        do(send(this, jm_setObjectFile, [send(l_hashMap, jm_get, [fld(l_transformInfoData, f_OBJECTFILENAME)])])),
        do(send(this, jm_setObject, [send(l_hashMap, jm_get, [fld(l_transformInfoData, f_OBJECT)])])),
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        local(l_objectConfigString, send(l_hashMap, jm_get, [fld(l_transformInfoData, f_OBJECTCONFIG)])),
        if(send(l_stringValidationUtil, jm_isValidRequired, [l_objectConfigString, 10, sf('JcAbSqlData', 'MAXBLOB')]), [
            do(send(this, jm_setObjectConfig, [l_objectConfigString]))], [
            do(send(this, jm_setObjectConfig, [send(new('JcTransformInfoObjectConfig', [this]), jm_toString, [])]))]),
        if(not(send(l_stringValidationUtil, jm_isEmpty, [send(l_hashMap, jm_get, [fld(l_transformInfoData, f_OBJECTCONFIGFILENAME)])])), [
            do(send(this, jm_setObjectConfigFile, [send(l_hashMap, jm_get, [fld(l_transformInfoData, f_OBJECTCONFIGFILENAME)])]))], []),
        do(send(this, jm_setTemplateFile, [send(l_hashMap, jm_get, [fld(l_transformInfoData, f_TEMPLATEFILENAME)])])),
        do(send(this, jm_setTemplate, [send(l_hashMap, jm_get, [fld(l_transformInfoData, f_TEMPLATE)])])),
        do(send(this, jm_setDataFile, [send(l_hashMap, jm_get, [fld(l_transformInfoData, f_DATAFILENAME)])])),
        do(send(this, jm_setData, [send(l_hashMap, jm_get, [fld(l_transformInfoData, f_DATA)])])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
            do(send(fld(this, f_logUtil_TransformInfoHttp), jm_putF, [send(this, jm_log, []), this, "set()"]))], [])]).

    
jmethod('JcTransformInfoHttp', i, jm_getWeblisketSession, [],
    [nop,
        ret(send(fld(this, f_abContext), jm_getWeblisketSession, []))]).

    
jmethod('JcTransformInfoHttp', i, jm_getPageContext, [],
    [nop,
        ret(send(fld(this, f_abContext), jm_getPageContext, []))]).

    
jmethod('JcTransformInfoHttp', i, jm_getPropertiesHashMap, [],
    [nop,
        ret(send(fld(this, f_abContext), jm_getPropertiesHashMap, []))]).

    
jmethod('JcTransformInfoHttp', i, jm_getTemplateFilePath, [],
    [nop,
        ret(new('JcAbPath', [cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH))), send(this, jm_getTemplateFile, [])]))]).

    
jmethod('JcTransformInfoHttp', i, jm_getObjectConfigFilePath, [],
    [nop,
        ret(new('JcAbPath', [cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH))), send(this, jm_getObjectConfigFile, [])]))]).

    
jmethod('JcTransformInfoHttp', i, jm_getDataFilePath, [],
    [nop,
        ret(new('JcAbPath', [cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH))), send(this, jm_getDataFile, [])]))]).

