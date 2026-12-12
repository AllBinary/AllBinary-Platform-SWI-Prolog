% Generated Code Do Not Modify

jclass('JcTransformTemplateCustomizerUtil', 'JObject', [], [f_logUtil = null, f_CUSTOMIZER_NAME = null, f_BODY_VIEWNAMEKEY = null, f_TITLE_VIEWNAMEKEY = null, f_GLOBALS_NEW = null, f_GLOBALS_INSERT = null, f_GLOBALS_DELETE = null, f_GLOBALS_EDIT = null, f_GLOBALS_UPDATE = null], ['instance' = null], 'org.allbinary.logic.visual.transform.template.util', class).

jmethod('JcTransformTemplateCustomizerUtil', s, jclinit, [],
    [nop,
        set(sf('JcTransformTemplateCustomizerUtil', 'instance'), new('JcTransformTemplateCustomizerUtil', []))]).

    
jmethod('JcTransformTemplateCustomizerUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformTemplateCustomizerUtil', 'instance'))]).

    
jmethod('JcTransformTemplateCustomizerUtil', s, jnew, [],
    [ret(alloc('JcTransformTemplateCustomizerUtil', jinit_JcTransformTemplateCustomizerUtil, [], false))]).

jmethod('JcTransformTemplateCustomizerUtil', i, jinit_JcTransformTemplateCustomizerUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_SPACE, fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)),
        set(fld(this, f_CUSTOMIZER_NAME), cat(str(l_SPACE), str(sf('JcCustomizerTransformInfoData', 'NAME')))),
        set(fld(this, f_BODY_VIEWNAMEKEY), cat(str(l_SPACE), str(fld(scall('JcBodyData', jm_getInstance, []), f_VIEWNAMEKEY)))),
        set(fld(this, f_TITLE_VIEWNAMEKEY), cat(str(l_SPACE), str(fld(scall('JcTitleData', jm_getInstance, []), f_VIEWNAMEKEY)))),
        set(fld(this, f_GLOBALS_NEW), cat(str(sf('JcGLOBALS2', 'NEW')), str(l_SPACE))),
        set(fld(this, f_GLOBALS_INSERT), cat(str(fld(l_commonStrings, f_INSERT)), str(l_SPACE))),
        set(fld(this, f_GLOBALS_DELETE), cat(str(fld(l_commonStrings, f_DELETE)), str(l_SPACE))),
        set(fld(this, f_GLOBALS_EDIT), cat(str(sf('JcGLOBALS2', 'EDIT')), str(l_SPACE))),
        set(fld(this, f_GLOBALS_UPDATE), cat(str(fld(l_commonStrings, f_UPDATE)), str(l_SPACE)))]).

    
jmethod('JcTransformTemplateCustomizerUtil', i, jm_getPageNameHack, [l_viewName, l_storeName],
    [nop,
        local(l_SPACE, fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)),
        local(l_ONE_EMPTY_STRING_ARRAY, fld(scall('JcStringUtil', jm_getInstance, []), f_ONE_EMPTY_STRING_ARRAY)),
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [arr([cat(str(l_viewName), str(l_SPACE))]), l_ONE_EMPTY_STRING_ARRAY])),
        do(send(l_hashMap, jm_put, [arr([cat(str(l_storeName), str(l_SPACE))]), l_ONE_EMPTY_STRING_ARRAY])),
        do(send(l_hashMap, jm_put, [arr([fld(this, f_CUSTOMIZER_NAME)]), l_ONE_EMPTY_STRING_ARRAY])),
        do(send(l_hashMap, jm_put, [arr([fld(this, f_BODY_VIEWNAMEKEY)]), l_ONE_EMPTY_STRING_ARRAY])),
        do(send(l_hashMap, jm_put, [arr([fld(this, f_TITLE_VIEWNAMEKEY)]), l_ONE_EMPTY_STRING_ARRAY])),
        do(send(l_hashMap, jm_put, [arr([fld(this, f_GLOBALS_NEW)]), l_ONE_EMPTY_STRING_ARRAY])),
        do(send(l_hashMap, jm_put, [arr([fld(this, f_GLOBALS_INSERT)]), l_ONE_EMPTY_STRING_ARRAY])),
        do(send(l_hashMap, jm_put, [arr([fld(this, f_GLOBALS_DELETE)]), l_ONE_EMPTY_STRING_ARRAY])),
        do(send(l_hashMap, jm_put, [arr([fld(this, f_GLOBALS_EDIT)]), l_ONE_EMPTY_STRING_ARRAY])),
        do(send(l_hashMap, jm_put, [arr([fld(this, f_GLOBALS_UPDATE)]), l_ONE_EMPTY_STRING_ARRAY])),
        local(l_replace, null),
        local(l_rootViewName, send(l_replace, jm_all, [l_viewName])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("RootViewName for ObjectConfig: "), str(l_rootViewName)), this, "getPageNameHack"]))], []),
        ret(l_rootViewName)]).

