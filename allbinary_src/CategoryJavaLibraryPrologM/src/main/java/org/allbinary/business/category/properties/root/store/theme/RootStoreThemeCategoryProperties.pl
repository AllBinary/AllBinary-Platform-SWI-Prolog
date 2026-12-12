% Generated Code Do Not Modify

jclass('JcRootStoreThemeCategoryProperties', 'JcRootStoreCategoryProperties', [], [], [], 'org.allbinary.business.category.properties.root.store.theme', class).

jmethod('JcRootStoreThemeCategoryProperties', s, jclinit, [],
    [nop,
        do(scall('JcRootStoreCategoryProperties', jclinit, []))]).

    
jmethod('JcRootStoreThemeCategoryProperties', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcRootStoreThemeCategoryProperties', jinit_JcRootStoreThemeCategoryProperties, [l_transformInfoInterface], false))]).

jmethod('JcRootStoreThemeCategoryProperties', i, jinit_JcRootStoreThemeCategoryProperties, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcRootStoreCategoryProperties', jinit_JcRootStoreCategoryProperties, [l_transformInfoInterface]))]).

    
jmethod('JcRootStoreThemeCategoryProperties', s, jnew, [l_transformInfoInterface, l_abPath],
    [ret(alloc('JcRootStoreThemeCategoryProperties', jinit_JcRootStoreThemeCategoryProperties, [l_transformInfoInterface, l_abPath], false))]).

jmethod('JcRootStoreThemeCategoryProperties', i, jinit_JcRootStoreThemeCategoryProperties, [l_transformInfoInterface, l_abPath],
    [ret(overload(this, [jinit_JcRootStoreThemeCategoryProperties__1, jinit_JcRootStoreThemeCategoryProperties__2, jinit_JcRootStoreThemeCategoryProperties__3], [['L:JcTransformInfoInterface', 'L:JcAbPath'], ['L:JcTransformInfoInterface', 'L:JcNode'], ['L:JcTransformInfoInterface', 'L:JcHashMap']], [l_transformInfoInterface, l_abPath]))]).

jmethod('JcRootStoreThemeCategoryProperties', i, jinit_JcRootStoreThemeCategoryProperties__1, [l_transformInfoInterface, l_abPath],
    [nop,
        do(nv(this, 'JcRootStoreCategoryProperties', jinit_JcRootStoreCategoryProperties, [l_transformInfoInterface, l_abPath]))]).

    
jmethod('JcRootStoreThemeCategoryProperties', i, jinit_JcRootStoreThemeCategoryProperties__2, [l_transformInfoInterface, l_node],
    [nop,
        do(nv(this, 'JcRootStoreCategoryProperties', jinit_JcRootStoreCategoryProperties, [l_transformInfoInterface, l_node]))]).

    
jmethod('JcRootStoreThemeCategoryProperties', i, jinit_JcRootStoreThemeCategoryProperties__3, [l_transformInfoInterface, l_categoryPropertiesHashMap],
    [nop,
        do(nv(this, 'JcRootStoreCategoryProperties', jinit_JcRootStoreCategoryProperties, [l_transformInfoInterface, l_categoryPropertiesHashMap]))]).

    
jmethod('JcRootStoreThemeCategoryProperties', i, jm_initPath, [],
    [nop,
        local(l_transformInfoHttpStoreInterface, fld(this, f_transformInfoInterface)),
        local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(l_transformInfoHttpStoreInterface, jm_getStoreName, [])])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)])),
        do(send(l_stringBuffer, jm_append, [send(l_storeFrontInterface, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_THEMEPATH)])),
        local(l_abPath, new('JcAbPath', [send(l_stringBuffer, jm_toString, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        local(l_httpServletRequest, send(send(l_transformInfoHttpStoreInterface, jm_getPageContext, []), jm_getRequest, [])),
        set(fld(this, f_webAppAbPath), new('JcAbPath', [cat(str(send(l_httpServletRequest, jm_getContextPath, [])), str(send(l_abPath, jm_toString, []))), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        do(send(this, jm_setRootFilePath, [new('JcAbPath', [cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(send(l_abPath, jm_toString, []))), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])]))]).

