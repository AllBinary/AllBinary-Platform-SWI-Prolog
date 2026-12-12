% Generated Code Do Not Modify

jclass('JcBasicWeightShippingModuleView', 'JcBasicWeightShippingModule', ['JcDomNodeInterface'], [f_logUtil = null], [], 'org.allbinary.business.user.commerce.shipping.modules', class).

jmethod('JcBasicWeightShippingModuleView', s, jclinit, [],
    [nop,
        do(scall('JcBasicWeightShippingModule', jclinit, []))]).

    
jmethod('JcBasicWeightShippingModuleView', s, jnew, [],
    [ret(alloc('JcBasicWeightShippingModuleView', jinit_JcBasicWeightShippingModuleView, [], false))]).

jmethod('JcBasicWeightShippingModuleView', i, jinit_JcBasicWeightShippingModuleView, [],
    [nop,
        do(nv(this, 'JcBasicWeightShippingModule', jinit_JcBasicWeightShippingModule, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcBasicWeightShippingModuleView', i, jm_isValid, [],
    [nop,
        ret(null)]).

    
jmethod('JcBasicWeightShippingModuleView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcBasicWeightShippingModuleView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcBasicWeightShippingModuleView', i, jm_validationInfo, [],
    [nop,
        ret(null)]).

    
jmethod('JcBasicWeightShippingModuleView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_shippingMethodNode, send(l_document, jm_createElement, [sf('JcShippingMethodData', 'NAME')])),
            do(send(l_shippingMethodNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcShippingMethodData', 'NAME'), send(this, jm_getName, [])])])),
            do(send(l_shippingMethodNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcShippingMethodData', 'DESCRIPTION'), send(this, jm_getDescription, [])])])),
            ret(l_shippingMethodNode)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "toXmlNode", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcBasicWeightShippingModuleView', i, jm_toXmlDoc, [],
    [nop,
        try([
            local(l_document, scall('JcDomDocumentHelper', jm_create, [])),
            ret(l_document)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "toXmlDoc", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcBasicWeightShippingModuleView', i, jm_view, [],
    [nop,
        try([
            ret(fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view", l_e]))], []),
            ret(null)])], none)]).

