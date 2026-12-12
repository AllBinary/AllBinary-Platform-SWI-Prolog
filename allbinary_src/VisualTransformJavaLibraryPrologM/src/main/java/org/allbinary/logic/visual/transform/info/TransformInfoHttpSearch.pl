% Generated Code Do Not Modify

jclass('JcTransformInfoHttpSearch', 'JcTransformInfoHttp', [], [], [], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfoHttpSearch', s, jclinit, [],
    [nop,
        do(scall('JcTransformInfoHttp', jclinit, []))]).

    
jmethod('JcTransformInfoHttpSearch', s, jnew, [l_searchRequest],
    [ret(alloc('JcTransformInfoHttpSearch', jinit_JcTransformInfoHttpSearch, [l_searchRequest], false))]).

jmethod('JcTransformInfoHttpSearch', i, jinit_JcTransformInfoHttpSearch, [l_searchRequest],
    [nop,
        do(nv(this, 'JcTransformInfoHttp', jinit_JcTransformInfoHttp, [send(l_searchRequest, jm_getPropertiesHashMap, []), send(l_searchRequest, jm_getPageContext, [])])),
        if(ne(send(send(l_searchRequest, jm_getStoreFront, []), jm_getName, []), null), [
            do(send(this, jm_setStoreName, [send(send(l_searchRequest, jm_getStoreFront, []), jm_getName, [])]))], [
            do(send(this, jm_setStoreName, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]),
        local(l_dataFileName, send(l_searchRequest, jm_getXslFile, [])),
        do(send(this, jm_setTemplateFile, [l_dataFileName]))]).

    
jmethod('JcTransformInfoHttpSearch', i, jm_getPath, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getStoreName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcTransformInfoHttpSearch', i, jm_getTemplateFilePath, [],
    [nop,
        ret(new('JcAbPath', [send(this, jm_getPath, []), send(this, jm_getTemplateFile, [])]))]).

    
jmethod('JcTransformInfoHttpSearch', i, jm_getObjectConfigFilePath, [],
    [nop,
        ret(new('JcAbPath', [send(this, jm_getPath, []), send(this, jm_getObjectConfigFile, [])]))]).

    
jmethod('JcTransformInfoHttpSearch', i, jm_getDataFilePath, [],
    [nop,
        ret(new('JcAbPath', [send(this, jm_getPath, []), send(this, jm_getDataFile, [])]))]).

