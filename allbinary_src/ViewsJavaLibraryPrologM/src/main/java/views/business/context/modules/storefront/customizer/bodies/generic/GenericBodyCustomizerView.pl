% Generated Code Do Not Modify

jclass('JcGenericBodyCustomizerView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_GenericBodyCustomizerView = null, f_body = null], ['NAME' = null], 'views.business.context.modules.storefront.customizer.bodies.generic', class).

jmethod('JcGenericBodyCustomizerView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, [])),
        set(sf('JcGenericBodyCustomizerView', 'NAME'), "None")]).

    
jmethod('JcGenericBodyCustomizerView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcGenericBodyCustomizerView', jinit_JcGenericBodyCustomizerView, [l_transformInfoInterface], false))]).

jmethod('JcGenericBodyCustomizerView', i, jinit_JcGenericBodyCustomizerView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_GenericBodyCustomizerView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcGenericBodyCustomizerView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [fld(this, f_body)])),
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcGenericBodyCustomizerView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_pageName, send(scall('JcTransformTemplateCustomizerUtil', jm_getInstance, []), jm_getPageNameHack, [send(send(this, jm_getTransformInfoInterface, []), jm_getName, []), send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])])),
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_pageName]), [
            set(l_pageName, sf('JcGenericBodyCustomizerView', 'NAME'))], []),
        ret(scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcPageData', jm_getInstance, []), f_NAME), l_pageName]))]).

    
jmethod('JcGenericBodyCustomizerView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            local(l_success, scall('JcXmlDocumentHelper', jm_toString, [send(this, jm_getDoc, [])])),
            local(l_result, send(new('JcStoreTransformer', [fld(this, f_abeClientInformation), send(this, jm_getTransformInfoInterface, [])]), jm_translate, [l_success])),
            ret(scall('JcStringEscapeUtils', jm_unescapeHtml3, [l_result]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_GenericBodyCustomizerView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

