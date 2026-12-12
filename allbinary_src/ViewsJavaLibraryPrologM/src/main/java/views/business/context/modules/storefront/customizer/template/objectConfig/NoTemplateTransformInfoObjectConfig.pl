% Generated Code Do Not Modify

jclass('JcNoTemplateTransformInfoObjectConfig', 'JcTransformInfoObjectConfig', [], [f_logUtil_NoTemplateTransformInfoObjectConfig = null], [], 'views.business.context.modules.storefront.customizer.template.objectConfig', class).

jmethod('JcNoTemplateTransformInfoObjectConfig', s, jclinit, [],
    [nop,
        do(scall('JcTransformInfoObjectConfig', jclinit, []))]).

    
jmethod('JcNoTemplateTransformInfoObjectConfig', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcNoTemplateTransformInfoObjectConfig', jinit_JcNoTemplateTransformInfoObjectConfig, [l_transformInfoInterface], false))]).

jmethod('JcNoTemplateTransformInfoObjectConfig', i, jinit_JcNoTemplateTransformInfoObjectConfig, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcTransformInfoObjectConfig', jinit_JcTransformInfoObjectConfig, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_NoTemplateTransformInfoObjectConfig), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcNoTemplateTransformInfoObjectConfig', s, jnew, [l_transformInfoInterface, l_document],
    [ret(alloc('JcNoTemplateTransformInfoObjectConfig', jinit_JcNoTemplateTransformInfoObjectConfig, [l_transformInfoInterface, l_document], false))]).

jmethod('JcNoTemplateTransformInfoObjectConfig', i, jinit_JcNoTemplateTransformInfoObjectConfig, [l_transformInfoInterface, l_document],
    [nop,
        do(nv(this, 'JcTransformInfoObjectConfig', jinit_JcTransformInfoObjectConfig, [l_transformInfoInterface, l_document])),
        set(fld(this, f_logUtil_NoTemplateTransformInfoObjectConfig), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setDocument, [send(this, jm_generate, [send(this, jm_toXmlDoc, [])])]))]).

    
jmethod('JcNoTemplateTransformInfoObjectConfig', s, jnew, [l_transformInfoInterface, l_name, l_type],
    [ret(alloc('JcNoTemplateTransformInfoObjectConfig', jinit_JcNoTemplateTransformInfoObjectConfig, [l_transformInfoInterface, l_name, l_type], false))]).

jmethod('JcNoTemplateTransformInfoObjectConfig', i, jinit_JcNoTemplateTransformInfoObjectConfig, [l_transformInfoInterface, l_name, l_type],
    [nop,
        do(nv(this, 'JcTransformInfoObjectConfig', jinit_JcTransformInfoObjectConfig, [l_transformInfoInterface, l_name, l_type])),
        set(fld(this, f_logUtil_NoTemplateTransformInfoObjectConfig), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setDocument, [send(this, jm_generate, [send(this, jm_toXmlDoc, [])])]))]).

    
jmethod('JcNoTemplateTransformInfoObjectConfig', i, jm_generate, [l_objectConfigDocument],
    [nop,
        local(l_docString, scall('JcXmlDocumentHelper', jm_toString, [l_objectConfigDocument])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_NoTemplateTransformInfoObjectConfig), jm_putF, [cat(str("Initial ObjectConfig: "), str(l_docString)), this, "generate()"]))], []),
        local(l_storeName, send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])),
        local(l_viewName, send(send(this, jm_getTransformInfoInterface, []), jm_getName, [])),
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_VARKEY, fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_VARKEY)),
        do(send(l_hashMap, jm_put, [cat(str(l_VARKEY), str(fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME))), l_storeName])),
        do(send(l_hashMap, jm_put, [cat(str(l_VARKEY), str(fld(scall('JcTransformInfoData', jm_getInstance, []), f_OWNER))), l_viewName])),
        local(l_pageName, send(scall('JcTransformTemplateCustomizerUtil', jm_getInstance, []), jm_getPageNameHack, [send(send(this, jm_getTransformInfoInterface, []), jm_getName, []), send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])])),
        do(send(l_hashMap, jm_put, [cat(str(l_VARKEY), str(fld(scall('JcTransformInfoData', jm_getInstance, []), f_PARTIAL))), l_pageName])),
        local(l_replace, new('JcReplace', [l_hashMap])),
        local(l_newObjectConfigDocument, scall('JcDomDocumentHelper', jm_create, [send(l_replace, jm_all, [l_docString])])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_NoTemplateTransformInfoObjectConfig), jm_putF, [cat(str("Final ObjectConfig: "), str(scall('JcXmlDocumentHelper', jm_toString, [l_newObjectConfigDocument]))), this, "generate()"]))], []),
        ret(l_newObjectConfigDocument)]).

