% Generated Code Do Not Modify

jclass('JcPickUpShippingModuleView', 'JcPickUpShippingModule', ['JcDomNodeInterface'], [f_logUtil = null], [], 'org.allbinary.business.user.commerce.shipping.modules', class).

jmethod('JcPickUpShippingModuleView', s, jclinit, [],
    [nop,
        do(scall('JcPickUpShippingModule', jclinit, []))]).

    
jmethod('JcPickUpShippingModuleView', s, jnew, [],
    [ret(alloc('JcPickUpShippingModuleView', jinit_JcPickUpShippingModuleView, [], false))]).

jmethod('JcPickUpShippingModuleView', i, jinit_JcPickUpShippingModuleView, [],
    [nop,
        do(nv(this, 'JcPickUpShippingModule', jinit_JcPickUpShippingModule, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcPickUpShippingModuleView', i, jm_isValid, [],
    [nop,
        ret(null)]).

    
jmethod('JcPickUpShippingModuleView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcPickUpShippingModuleView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcPickUpShippingModuleView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcPickUpShippingModuleView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_shippingMethodNode, send(l_document, jm_createElement, [sf('JcShippingMethodData', 'NAME')])),
            do(send(l_shippingMethodNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcShippingMethodData', 'NAME'), send(this, jm_getName, [])])])),
            do(send(l_shippingMethodNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcShippingMethodData', 'DESCRIPTION'), send(this, jm_getDescription, [])])])),
            ret(l_shippingMethodNode)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "toXmlNode", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcPickUpShippingModuleView', i, jm_validationInfo, [],
    [nop,
        ret(null)]).

    
jmethod('JcPickUpShippingModuleView', i, jm_view, [],
    [nop,
        ret(null)]).

