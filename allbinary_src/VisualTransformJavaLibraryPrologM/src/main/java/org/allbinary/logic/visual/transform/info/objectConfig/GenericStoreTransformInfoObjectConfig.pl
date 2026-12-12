% Generated Code Do Not Modify

jclass('JcGenericStoreTransformInfoObjectConfig', 'JcTransformInfoObjectConfig', [], [f_logUtil_GenericStoreTransformInfoObjectConfig = null, f_abeClientInformation = null], [], 'org.allbinary.logic.visual.transform.info.objectConfig', class).

jmethod('JcGenericStoreTransformInfoObjectConfig', s, jclinit, [],
    [nop,
        do(scall('JcTransformInfoObjectConfig', jclinit, []))]).

    
jmethod('JcGenericStoreTransformInfoObjectConfig', s, jnew, [l_abeClientInformation, l_transformInfoInterface],
    [ret(alloc('JcGenericStoreTransformInfoObjectConfig', jinit_JcGenericStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface], false))]).

jmethod('JcGenericStoreTransformInfoObjectConfig', i, jinit_JcGenericStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcTransformInfoObjectConfig', jinit_JcTransformInfoObjectConfig, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_GenericStoreTransformInfoObjectConfig), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), l_abeClientInformation)]).

    
jmethod('JcGenericStoreTransformInfoObjectConfig', s, jnew, [l_abeClientInformation, l_transformInfoInterface, l_document],
    [ret(alloc('JcGenericStoreTransformInfoObjectConfig', jinit_JcGenericStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_document], false))]).

jmethod('JcGenericStoreTransformInfoObjectConfig', i, jinit_JcGenericStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_document],
    [nop,
        do(nv(this, 'JcTransformInfoObjectConfig', jinit_JcTransformInfoObjectConfig, [l_transformInfoInterface, l_document])),
        set(fld(this, f_logUtil_GenericStoreTransformInfoObjectConfig), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), l_abeClientInformation),
        do(send(this, jm_setDocument, [send(this, jm_generate, [send(this, jm_toXmlDoc, [])])]))]).

    
jmethod('JcGenericStoreTransformInfoObjectConfig', s, jnew, [l_abeClientInformation, l_transformInfoInterface, l_name, l_type],
    [ret(alloc('JcGenericStoreTransformInfoObjectConfig', jinit_JcGenericStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_name, l_type], false))]).

jmethod('JcGenericStoreTransformInfoObjectConfig', i, jinit_JcGenericStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_name, l_type],
    [nop,
        do(nv(this, 'JcTransformInfoObjectConfig', jinit_JcTransformInfoObjectConfig, [l_transformInfoInterface, l_name, l_type])),
        set(fld(this, f_logUtil_GenericStoreTransformInfoObjectConfig), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), l_abeClientInformation),
        do(send(this, jm_setDocument, [send(this, jm_generate, [send(this, jm_toXmlDoc, [])])]))]).

    
jmethod('JcGenericStoreTransformInfoObjectConfig', i, jm_generate, [l_objectConfigDocument],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["TransformInfo: "])),
            if(ne(send(this, jm_getTransformInfoInterface, []), null), [
                do(send(l_stringBuffer, jm_append, [send(send(this, jm_getTransformInfoInterface, []), jm_getName, [])]))], [
                do(send(l_stringBuffer, jm_append, ["No Owner!?#@"]))]),
            do(send(fld(this, f_logUtil_GenericStoreTransformInfoObjectConfig), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "generate()"]))], []),
        local(l_transformInfoHttpStoreInterface, send(this, jm_getTransformInfoInterface, [])),
        local(l_objectConfigDocumentString, scall('JcXmlDocumentHelper', jm_toString, [l_objectConfigDocument])),
        local(l_replaceHashMap, send(this, jm_createReplaceHashMap, [l_transformInfoHttpStoreInterface, l_objectConfigDocumentString])),
        ret(send(this, jm_generate, [l_objectConfigDocumentString, l_replaceHashMap]))]).

    
jmethod('JcGenericStoreTransformInfoObjectConfig', i, jm_createReplaceHashMap, [l_transformInfoHttpStoreInterface, l_objectConfigDocumentString],
    [nop,
        local(l_storeName, send(l_transformInfoHttpStoreInterface, jm_getStoreName, [])),
        local(l_hashMap, send(this, jm_createHashMap, [l_transformInfoHttpStoreInterface, l_objectConfigDocumentString])),
        local(l_transformInfoObjectConfigData, scall('JcTransformInfoObjectConfigData', jm_getInstance, [])),
        do(send(l_hashMap, jm_put, [cat(str(fld(l_transformInfoObjectConfigData, f_VARKEY)), str(fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME))), l_storeName])),
        local(l_pageName, send(scall('JcTransformTemplateCustomizerUtil', jm_getInstance, []), jm_getPageNameHack, [send(send(this, jm_getTransformInfoInterface, []), jm_getName, []), l_storeName])),
        do(send(l_hashMap, jm_put, [cat(str(fld(l_transformInfoObjectConfigData, f_VARKEY)), str(fld(scall('JcTransformInfoData', jm_getInstance, []), f_PARTIAL))), l_pageName])),
        ret(l_hashMap)]).

    
jmethod('JcGenericStoreTransformInfoObjectConfig', i, jm_createHashMap, [l_transformInfoHttpStoreInterface, l_objectConfigDocumentString],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_storeName, send(l_transformInfoHttpStoreInterface, jm_getStoreName, [])),
        local(l_propertiesHashMap, send(l_transformInfoHttpStoreInterface, jm_getPropertiesHashMap, [])),
        local(l_templateNameOverride, send(scall('JcStringUtil', jm_getInstance, []), jm_getNonNull, [send(l_propertiesHashMap, jm_get, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_PARTIAL)])])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_GenericStoreTransformInfoObjectConfig), jm_putF, [cat(str("TemplateNameOverride: "), str(l_templateNameOverride)), this, "generate()"]))], []),
        local(l_templateNameStringBuffer, new('JcStringMaker', [])),
        do(send(l_templateNameStringBuffer, jm_append, [l_storeName])),
        do(send(l_templateNameStringBuffer, jm_append, [l_templateNameOverride])),
        do(send(l_templateNameStringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_templateNameStringBuffer, jm_append, [sf('JcRootTransformInfoData', 'NAME')])),
        local(l_templateNameKey, cat(str(fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_VARKEY)), str(fld(scall('JcTransformInfoData', jm_getInstance, []), f_OWNER)))),
        if(ne(send(l_objectConfigDocumentString, jm_indexOf, [l_templateNameKey]), neg(i, 1)), [
            local(l_templateInterface, send(scall('JcTransformTemplateFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), send(l_templateNameStringBuffer, jm_toString, []), send(l_transformInfoHttpStoreInterface, jm_getPropertiesHashMap, []), send(l_transformInfoHttpStoreInterface, jm_getPageContext, [])])),
            local(l_selectedTemplate, send(l_templateInterface, jm_getName, [])),
            do(send(l_hashMap, jm_put, [l_templateNameKey, l_selectedTemplate]))], []),
        ret(l_hashMap)]).

    
jmethod('JcGenericStoreTransformInfoObjectConfig', i, jm_generate, [l_objectConfigDocumentString, l_hashMap],
    [nop,
        local(l_replace, new('JcReplace', [l_hashMap])),
        local(l_newObjectConfigDocument, scall('JcDomDocumentHelper', jm_create, [send(l_replace, jm_all, [l_objectConfigDocumentString])])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_GenericStoreTransformInfoObjectConfig), jm_putF, [cat(str("Final ObjectConfig: "), str(scall('JcXmlDocumentHelper', jm_toString, [l_newObjectConfigDocument]))), this, "generate()"]))], []),
        ret(l_newObjectConfigDocument)]).

