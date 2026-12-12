% Generated Code Do Not Modify

jclass('JcNoShippingModuleView', 'JcNoShippingModule', ['JcDomNodeInterface'], [f_logUtil = null], [], 'org.allbinary.business.user.commerce.shipping.modules', class).

jmethod('JcNoShippingModuleView', s, jclinit, [],
    [nop,
        do(scall('JcNoShippingModule', jclinit, []))]).

    
jmethod('JcNoShippingModuleView', s, jnew, [],
    [ret(alloc('JcNoShippingModuleView', jinit_JcNoShippingModuleView, [], false))]).

jmethod('JcNoShippingModuleView', i, jinit_JcNoShippingModuleView, [],
    [nop,
        do(nv(this, 'JcNoShippingModule', jinit_JcNoShippingModule, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcNoShippingModuleView', i, jm_isValid, [],
    [nop,
        ret(null)]).

    
jmethod('JcNoShippingModuleView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNoShippingModuleView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcNoShippingModuleView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNoShippingModuleView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_shippingMethodNode, send(l_document, jm_createElement, [sf('JcShippingMethodData', 'NAME')])),
            do(send(l_shippingMethodNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcShippingMethodData', 'NAME'), send(this, jm_getName, [])])])),
            do(send(l_shippingMethodNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcShippingMethodData', 'DESCRIPTION'), send(this, jm_getDescription, [])])])),
            ret(l_shippingMethodNode)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "toXmlNode", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcNoShippingModuleView', i, jm_validationInfo, [],
    [nop,
        ret(null)]).

    
jmethod('JcNoShippingModuleView', i, jm_view, [],
    [nop,
        ret(null)]).

