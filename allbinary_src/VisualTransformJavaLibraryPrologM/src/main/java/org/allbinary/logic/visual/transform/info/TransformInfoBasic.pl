% Generated Code Do Not Modify

jclass('JcTransformInfoBasic', 'JcAbContext', ['JcTransformInfoHttpInterface'], [f_storeFrontInterface = null], [], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfoBasic', s, jclinit, [],
    [nop,
        do(scall('JcAbContext', jclinit, []))]).

    
jmethod('JcTransformInfoBasic', s, jnew, [l_storeFrontInterface, l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcTransformInfoBasic', jinit_JcTransformInfoBasic, [l_storeFrontInterface, l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcTransformInfoBasic', i, jinit_JcTransformInfoBasic, [l_storeFrontInterface, l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcAbContext', jinit_JcAbContext, [l_propertiesHashMap, l_pageContext])),
        set(fld(this, f_storeFrontInterface), l_storeFrontInterface)]).

    
jmethod('JcTransformInfoBasic', i, jm_getStoreName, [],
    [nop,
        ret(send(fld(this, f_storeFrontInterface), jm_getName, []))]).

    
jmethod('JcTransformInfoBasic', i, jm_log, [],
    [nop,
        ret(fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED))]).

    
jmethod('JcTransformInfoBasic', i, jm_override, [l_hashMap],
    [nop]).

    
jmethod('JcTransformInfoBasic', i, jm_getName, [],
    [nop,
        ret(null)]).

    
jmethod('JcTransformInfoBasic', i, jm_getObjectFile, [],
    [nop,
        ret(null)]).

    
jmethod('JcTransformInfoBasic', i, jm_getObject, [],
    [nop,
        ret(null)]).

    
jmethod('JcTransformInfoBasic', i, jm_getObjectConfigInterface, [],
    [nop,
        ret(null)]).

    
jmethod('JcTransformInfoBasic', i, jm_setObjectConfigInterface, [l_transformInfoObjectConfigInterface],
    [nop]).

    
jmethod('JcTransformInfoBasic', i, jm_getTemplateFilePath, [],
    [nop,
        ret(null)]).

    
jmethod('JcTransformInfoBasic', i, jm_getTemplateFile, [],
    [nop,
        ret(null)]).

    
jmethod('JcTransformInfoBasic', i, jm_getTemplate, [],
    [nop,
        ret(null)]).

    
jmethod('JcTransformInfoBasic', i, jm_getDataFilePath, [],
    [nop,
        ret(null)]).

    
jmethod('JcTransformInfoBasic', i, jm_getDataFile, [],
    [nop,
        ret(null)]).

    
jmethod('JcTransformInfoBasic', i, jm_getDataDocument, [],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcTransformInfoBasic', i, jm_setName, [l_value],
    [nop]).

    
jmethod('JcTransformInfoBasic', i, jm_setStoreName, [l_value],
    [nop]).

    
jmethod('JcTransformInfoBasic', i, jm_setObjectFile, [l_value],
    [nop]).

    
jmethod('JcTransformInfoBasic', i, jm_setObject, [l_anyType],
    [nop]).

    
jmethod('JcTransformInfoBasic', i, jm_setObjectConfigFile, [l_value],
    [nop]).

    
jmethod('JcTransformInfoBasic', i, jm_setTemplateFile, [l_value],
    [nop]).

    
jmethod('JcTransformInfoBasic', i, jm_setTemplate, [l_value],
    [nop]).

    
jmethod('JcTransformInfoBasic', i, jm_setDataFile, [l_value],
    [nop]).

    
jmethod('JcTransformInfoBasic', i, jm_setData, [l_value],
    [nop]).

    
jmethod('JcTransformInfoBasic', i, jm_setChild, [],
    [nop]).

    
jmethod('JcTransformInfoBasic', i, jm_isChild, [],
    [nop,
        ret(true)]).

    
jmethod('JcTransformInfoBasic', i, jm_getImportUriPath, [],
    [nop,
        ret(null)]).

    
jmethod('JcTransformInfoBasic', i, jm_setImportUriPath, [l_importUriPath],
    [nop]).

    
jmethod('JcTransformInfoBasic', i, jm_getKey, [],
    [nop,
        ret(null)]).

    
jmethod('JcTransformInfoBasic', i, jm_toVector, [],
    [nop,
        ret(null)]).

    
jmethod('JcTransformInfoBasic', i, jm_toHashMap, [],
    [nop,
        ret(null)]).

    
jmethod('JcTransformInfoBasic', i, jm_getWeblisketSession, [],
    [nop,
        ret(sup(this, 'JcAbContext', jm_getWeblisketSession, []))]).

    
jmethod('JcTransformInfoBasic', i, jm_getPageContext, [],
    [nop,
        ret(sup(this, 'JcAbContext', jm_getPageContext, []))]).

    
jmethod('JcTransformInfoBasic', i, jm_getPropertiesHashMap, [],
    [nop,
        ret(sup(this, 'JcAbContext', jm_getPropertiesHashMap, []))]).

