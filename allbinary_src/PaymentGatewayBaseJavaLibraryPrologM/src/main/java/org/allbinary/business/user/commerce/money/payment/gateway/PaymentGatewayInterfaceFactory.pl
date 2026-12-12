% Generated Code Do Not Modify

jclass('JcPaymentGatewayInterfaceFactory', 'JObject', ['JcPaymentGatewayInterfaceFactoryInterface'], [f_logUtil = null], [], 'org.allbinary.business.user.commerce.money.payment.gateway', class).

jmethod('JcPaymentGatewayInterfaceFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcPaymentGatewayInterfaceFactory', s, jnew, [],
    [ret(alloc('JcPaymentGatewayInterfaceFactory', jinit_JcPaymentGatewayInterfaceFactory, [], false))]).

jmethod('JcPaymentGatewayInterfaceFactory', i, jinit_JcPaymentGatewayInterfaceFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcPaymentGatewayInterfaceFactory', i, jm_getInstance, [l_httpServletRequest],
    [ret(overload(this, [jm_getInstance__1, jm_getInstance__2, jm_getInstance__3], [['L:JcHttpServletRequest'], ['L:JcBasicPaymentType'], ['L:JcHashMap']], [l_httpServletRequest]))]).

jmethod('JcPaymentGatewayInterfaceFactory', i, jm_getInstance__1, [l_httpServletRequest],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PAYMENT)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Getting", this, fld(l_commonStrings, f_GET_INSTANCE)]))], []),
            ret(send(this, jm_getInstance, [send(new('JcRequestParams', [l_httpServletRequest]), jm_toHashMap, [])]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PAYMENTERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "getInstance(HttpServletRequest)", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcPaymentGatewayInterfaceFactory', i, jm_getInstance__2, [l_paymentType],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, []), send(l_paymentType, jm_getName, [])])),
        ret(send(this, jm_getInstance, [l_hashMap]))]).

    
jmethod('JcPaymentGatewayInterfaceFactory', i, jm_getInstance__3, [l_hashMap],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        try([
            local(l_gatewayName, send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, [])])),
            local(l_paymentType, send(scall('JcBasicPaymentTypeUtil', jm_getInstance, []), jm_get, [l_gatewayName])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PAYMENT)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("Getting PaymentGatewayInterface for PaymentType: "), str(send(l_paymentType, jm_getName, [])))), str(" with: "))), str(l_hashMap)), this, fld(l_commonStrings, f_GET_INSTANCE)]))], []),
            local(l_paymentGatewayInterfaceFactoryInterface, send(l_paymentType, jm_getPaymentGatewayInterfaceFactoryInterface, [])),
            ret(send(l_paymentGatewayInterfaceFactoryInterface, jm_getInstance, [l_hashMap]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PAYMENTERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            throw(l_e)])], none)]).

