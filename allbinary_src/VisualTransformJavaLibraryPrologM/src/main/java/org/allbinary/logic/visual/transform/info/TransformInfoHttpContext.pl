% Generated Code Do Not Modify

jclass('JcTransformInfoHttpContext', 'JcTransformInfoHttp', [], [f_logUtil_TransformInfoHttpContext = null], [], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfoHttpContext', s, jclinit, [],
    [nop,
        do(scall('JcTransformInfoHttp', jclinit, []))]).

    
jmethod('JcTransformInfoHttpContext', s, jnew, [l_databaseHashMap, l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcTransformInfoHttpContext', jinit_JcTransformInfoHttpContext, [l_databaseHashMap, l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcTransformInfoHttpContext', i, jinit_JcTransformInfoHttpContext, [l_databaseHashMap, l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTransformInfoHttp', jinit_JcTransformInfoHttp, [l_databaseHashMap, l_propertiesHashMap, l_pageContext])),
        set(fld(this, f_logUtil_TransformInfoHttpContext), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Database HashMap: "])),
            do(send(l_stringBuffer, jm_append, [send(l_databaseHashMap, jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [jesc("\\nProperties HashMap: ")])),
            do(send(l_stringBuffer, jm_append, [send(l_propertiesHashMap, jm_toString, [])])),
            do(send(fld(this, f_logUtil_TransformInfoHttpContext), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        do(send(this, jm_setStoreName, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcTransformInfoHttpContext', s, jnew, [l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcTransformInfoHttpContext', jinit_JcTransformInfoHttpContext, [l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcTransformInfoHttpContext', i, jinit_JcTransformInfoHttpContext, [l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTransformInfoHttp', jinit_JcTransformInfoHttp, [l_propertiesHashMap, l_pageContext])),
        set(fld(this, f_logUtil_TransformInfoHttpContext), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_TransformInfoHttpContext), jm_putF, [cat(str("Properties HashMap: "), str(send(l_propertiesHashMap, jm_toString, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        do(send(this, jm_setStoreName, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcTransformInfoHttpContext', i, jm_getPath, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_INSTALLPATH)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getStoreName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcTransformInfoHttpContext', i, jm_getTemplateFilePath, [],
    [nop,
        ret(new('JcAbPath', [send(this, jm_getPath, []), send(this, jm_getTemplateFile, [])]))]).

    
jmethod('JcTransformInfoHttpContext', i, jm_getObjectConfigFilePath, [],
    [nop,
        ret(new('JcAbPath', [send(this, jm_getPath, []), send(this, jm_getObjectConfigFile, [])]))]).

    
jmethod('JcTransformInfoHttpContext', i, jm_getDataFilePath, [],
    [nop,
        ret(new('JcAbPath', [send(this, jm_getPath, []), send(this, jm_getDataFile, [])]))]).

