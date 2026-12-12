% Generated Code Do Not Modify

jclass('JcTransformInfoHttpStore', 'JcTransformInfoHttp', ['JcTransformInfoHttpStoreInterface'], [f_logUtil_TransformInfoHttpStore = null], [], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfoHttpStore', s, jclinit, [],
    [nop,
        do(scall('JcTransformInfoHttp', jclinit, []))]).

    
jmethod('JcTransformInfoHttpStore', s, jnew, [l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcTransformInfoHttpStore', jinit_JcTransformInfoHttpStore, [l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcTransformInfoHttpStore', i, jinit_JcTransformInfoHttpStore, [l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTransformInfoHttp', jinit_JcTransformInfoHttp, [l_propertiesHashMap, l_pageContext, true])),
        set(fld(this, f_logUtil_TransformInfoHttpStore), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_TransformInfoHttpStore), jm_putF, [cat(str("Properties HashMap: "), str(send(l_propertiesHashMap, jm_toString, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcTransformInfoHttpStore', s, jnew, [l_databaseHashMap, l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcTransformInfoHttpStore', jinit_JcTransformInfoHttpStore, [l_databaseHashMap, l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcTransformInfoHttpStore', i, jinit_JcTransformInfoHttpStore, [l_databaseHashMap, l_propertiesHashMap, l_pageContext],
    [ret(overload(this, [jinit_JcTransformInfoHttpStore__1, jinit_JcTransformInfoHttpStore__2], [['L:JcHashMap', 'L:JcHashMap', 'L:JcPageContext'], ['L:JcStoreFrontInterface', 'L:JcHashMap', 'L:JcPageContext']], [l_databaseHashMap, l_propertiesHashMap, l_pageContext]))]).

jmethod('JcTransformInfoHttpStore', i, jinit_JcTransformInfoHttpStore__1, [l_databaseHashMap, l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTransformInfoHttp', jinit_JcTransformInfoHttp, [l_databaseHashMap, l_propertiesHashMap, l_pageContext])),
        set(fld(this, f_logUtil_TransformInfoHttpStore), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Database HashMap: "])),
            do(send(l_stringBuffer, jm_append, [send(l_databaseHashMap, jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [jesc("\\nProperties HashMap: ")])),
            do(send(l_stringBuffer, jm_append, [send(l_propertiesHashMap, jm_toString, [])])),
            do(send(fld(this, f_logUtil_TransformInfoHttpStore), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "Constructor(HashMap, HashMap , PageContext)"]))], []),
        do(send(this, jm_setStoreName, [send(l_databaseHashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])]))]).

    
jmethod('JcTransformInfoHttpStore', i, jinit_JcTransformInfoHttpStore__2, [l_storeFrontInterface, l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTransformInfoHttp', jinit_JcTransformInfoHttp, [l_propertiesHashMap, l_pageContext])),
        set(fld(this, f_logUtil_TransformInfoHttpStore), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_TransformInfoHttpStore), jm_putF, [cat(str("Properties HashMap: "), str(send(l_propertiesHashMap, jm_toString, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        do(send(this, jm_setStoreName, [send(l_storeFrontInterface, jm_getName, [])]))]).

    
jmethod('JcTransformInfoHttpStore', i, jm_getPath, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getStoreName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcTransformInfoHttpStore', i, jm_getTemplateFilePath, [],
    [nop,
        ret(new('JcAbPath', [send(this, jm_getPath, []), send(this, jm_getTemplateFile, [])]))]).

    
jmethod('JcTransformInfoHttpStore', i, jm_getObjectConfigFilePath, [],
    [nop,
        ret(new('JcAbPath', [send(this, jm_getPath, []), send(this, jm_getObjectConfigFile, [])]))]).

    
jmethod('JcTransformInfoHttpStore', i, jm_getDataFilePath, [],
    [nop,
        ret(new('JcAbPath', [send(this, jm_getPath, []), send(this, jm_getDataFile, [])]))]).

    
jmethod('JcTransformInfoHttpStore', i, jm_setStoreName, [l_value],
    [nop,
        do(sup(this, 'JcTransformInfoHttp', jm_setStoreName, [l_value]))]).

    
jmethod('JcTransformInfoHttpStore', i, jm_getStoreName, [],
    [nop,
        ret(sup(this, 'JcTransformInfoHttp', jm_getStoreName, []))]).

