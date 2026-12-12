% Generated Code Do Not Modify

jclass('JcHttpContextView', 'JcHttpComponentView', [], [f_logUtil_HttpContextView = null, f_commonStrings_HttpContextView = null], [], 'views.business.context', class).

jmethod('JcHttpContextView', s, jclinit, [],
    [nop,
        do(scall('JcHttpComponentView', jclinit, []))]).

    
jmethod('JcHttpContextView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcHttpContextView', jinit_JcHttpContextView, [l_transformInfoInterface], false))]).

jmethod('JcHttpContextView', i, jinit_JcHttpContextView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpComponentView', jinit_JcHttpComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_HttpContextView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings_HttpContextView), scall('JcCommonStrings', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_HttpContextView), jm_putF, [cat(str("View Name: "), str(send(l_transformInfoInterface, jm_getName, []))), this, fld(fld(this, f_commonStrings_HttpContextView), f_CONSTRUCTOR)]))], []),
        do(send(this, jm_setTransformDocumentInterface, [scall('JcTransformHttpRequestDocumentFactory', jm_getInstance, [send(this, jm_getPageContext, []), send(this, jm_getWeblisketSession, [])])]))]).

    
jmethod('JcHttpContextView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_toXmlDoc, [])),
            local(l_success, scall('JcXmlDocumentHelper', jm_toString, [send(this, jm_getDoc, [])])),
            local(l_result, send(new('JcContextTransformer', [fld(this, f_abeClientInformation), send(this, jm_getTransformInfoInterface, [])]), jm_translate, [l_success])),
            ret(l_result)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_HttpContextView), jm_put, [fld(fld(this, f_commonStrings_HttpContextView), f_EXCEPTION), this, "view", l_e]))], []),
            throw(l_e)])], none)]).

