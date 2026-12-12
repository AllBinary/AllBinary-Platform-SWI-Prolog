% Generated Code Do Not Modify

jclass('JcTitleBodyCustomizerView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_TitleBodyCustomizerView = null, f_titleBody = null], ['NAME' = null], 'views.business.context.modules.storefront.customizer.bodies.generic.title', class).

jmethod('JcTitleBodyCustomizerView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, [])),
        set(sf('JcTitleBodyCustomizerView', 'NAME'), "None")]).

    
jmethod('JcTitleBodyCustomizerView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcTitleBodyCustomizerView', jinit_JcTitleBodyCustomizerView, [l_transformInfoInterface], false))]).

jmethod('JcTitleBodyCustomizerView', i, jinit_JcTitleBodyCustomizerView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_TitleBodyCustomizerView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTitleBodyCustomizerView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [fld(this, f_titleBody)])),
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcTitleBodyCustomizerView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_pageName, send(scall('JcTransformTemplateCustomizerUtil', jm_getInstance, []), jm_getPageNameHack, [send(send(this, jm_getTransformInfoInterface, []), jm_getName, []), send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])])),
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_pageName]), [
            set(l_pageName, sf('JcTitleBodyCustomizerView', 'NAME'))], []),
        ret(scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcPageData', jm_getInstance, []), f_NAME), l_pageName]))]).

    
jmethod('JcTitleBodyCustomizerView', i, jm_view, [],
    [nop,
        try([
            local(l_success, scall('JcXmlDocumentHelper', jm_toString, [send(this, jm_getDoc, [])])),
            local(l_result, send(new('JcStoreTransformer', [fld(this, f_abeClientInformation), send(this, jm_getTransformInfoInterface, [])]), jm_translate, [l_success])),
            ret(scall('JcStringEscapeUtils', jm_unescapeHtml3, [l_result]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_TitleBodyCustomizerView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

