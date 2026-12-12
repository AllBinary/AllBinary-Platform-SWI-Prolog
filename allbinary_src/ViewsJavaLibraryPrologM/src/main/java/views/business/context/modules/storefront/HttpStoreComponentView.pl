% Generated Code Do Not Modify

jclass('JcHttpStoreComponentView', 'JcHttpComponentView', [], [f_logUtil_HttpStoreComponentView = null, f_commonStrings_HttpStoreComponentView = null], [], 'views.business.context.modules.storefront', class).

jmethod('JcHttpStoreComponentView', s, jclinit, [],
    [nop,
        do(scall('JcHttpComponentView', jclinit, []))]).

    
jmethod('JcHttpStoreComponentView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface], false))]).

jmethod('JcHttpStoreComponentView', i, jinit_JcHttpStoreComponentView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpComponentView', jinit_JcHttpComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_HttpStoreComponentView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings_HttpStoreComponentView), scall('JcCommonStrings', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_HttpStoreComponentView), jm_putF, [cat(str("View Name: "), str(send(l_transformInfoInterface, jm_getName, []))), this, fld(fld(this, f_commonStrings_HttpStoreComponentView), f_CONSTRUCTOR)]))], []),
        do(send(this, jm_setTransformDocumentInterface, [scall('JcTransformStoreDocumentFactory', jm_getInstance, [send(this, jm_getPageContext, []), send(this, jm_getWeblisketSession, [])])]))]).

    
jmethod('JcHttpStoreComponentView', i, jm_view, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_HttpStoreComponentView), jm_putF, [fld(fld(this, f_commonStrings_HttpStoreComponentView), f_START), this, "view"]))], []),
            do(send(this, jm_toXmlDoc, [])),
            local(l_success, scall('JcXmlDocumentHelper', jm_toString, [send(this, jm_getDoc, [])])),
            local(l_result, send(new('JcStoreTransformer', [fld(this, f_abeClientInformation), send(this, jm_getTransformInfoInterface, [])]), jm_translate, [l_success])),
            ret(l_result)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_HttpStoreComponentView), jm_put, [fld(fld(this, f_commonStrings_HttpStoreComponentView), f_EXCEPTION), this, "view", l_e]))], []),
            throw(l_e)])], none)]).

