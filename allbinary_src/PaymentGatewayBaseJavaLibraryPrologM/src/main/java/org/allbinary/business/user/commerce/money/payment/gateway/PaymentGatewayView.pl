% Generated Code Do Not Modify

jclass('JcPaymentGatewayView', 'JObject', ['JcDomNodeInterface'], [f_logUtil = null, f_commonStrings = null, f_paymentGatewayInterface = null], [], 'org.allbinary.business.user.commerce.money.payment.gateway', class).

jmethod('JcPaymentGatewayView', s, jclinit, [],
    [nop]).

    
jmethod('JcPaymentGatewayView', s, jnew, [l_paymentGatewayInterface],
    [ret(alloc('JcPaymentGatewayView', jinit_JcPaymentGatewayView, [l_paymentGatewayInterface], false))]).

jmethod('JcPaymentGatewayView', i, jinit_JcPaymentGatewayView, [l_paymentGatewayInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_paymentGatewayInterface), l_paymentGatewayInterface)]).

    
jmethod('JcPaymentGatewayView', i, jm_getPaymentGatewayInterface, [],
    [nop,
        ret(fld(this, f_paymentGatewayInterface))]).

    
jmethod('JcPaymentGatewayView', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        ret(l_hashMap)]).

    
jmethod('JcPaymentGatewayView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "toXmlNode"]))], []),
            local(l_hashMap, send(new('JcPaymentGatewayMapping', [fld(this, f_paymentGatewayInterface)]), jm_toHashMap, [])),
            do(send(l_hashMap, jm_putAll, [send(this, jm_toHashMap, [])])),
            local(l_paymentGatewayNode, scall('JcModDomHelper', jm_createNodeWithValueNodes, [l_document, send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, []), l_hashMap])),
            ret(l_paymentGatewayNode)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "toXmlNode", l_e]))], []),
            throw(l_e)])], none)]).

