% Generated Code Do Not Modify

jclass('JcPaymentProcessorInterfaceFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.business.user.commerce.money.payment.gateway.processor', class).

jmethod('JcPaymentProcessorInterfaceFactory', s, jclinit, [],
    [nop,
        set(sf('JcPaymentProcessorInterfaceFactory', 'instance'), new('JcPaymentProcessorInterfaceFactory', []))]).

    
jmethod('JcPaymentProcessorInterfaceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPaymentProcessorInterfaceFactory', 'instance'))]).

    
jmethod('JcPaymentProcessorInterfaceFactory', s, jnew, [],
    [ret(alloc('JcPaymentProcessorInterfaceFactory', jinit_JcPaymentProcessorInterfaceFactory, [], false))]).

jmethod('JcPaymentProcessorInterfaceFactory', i, jinit_JcPaymentProcessorInterfaceFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcPaymentProcessorInterfaceFactory', i, jm_getInstance, [l_transformInfoInterface],
    [nop,
        try([
            local(l_paymentTransactionInterface, send(scall('JcPaymentTransactionInterfaceRequestFactory', jm_getInstance, []), jm_getInstance, [l_transformInfoInterface])),
            local(l_gatewayName, send(send(l_paymentTransactionInterface, jm_getOrderHistory, []), jm_getPaymentMethod, [])),
            if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_gatewayName])), [
                local(l_paymentType, send(scall('JcPaymentTypeUtil', jm_getInstance, []), jm_get, [l_gatewayName])),
                local(l_paymentProcessorInterfaceFactoryInterface, send(l_paymentType, jm_getPaymentProcessorInterfaceFactoryInterface, [])),
                ret(send(l_paymentProcessorInterfaceFactoryInterface, jm_getInstance, [l_transformInfoInterface, l_paymentTransactionInterface]))], []),
            throw(new('JcException', ["Error Getting PaymentProcessorInterface"]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PAYMENTERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            throw(l_e)])], none)]).

