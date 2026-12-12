% Generated Code Do Not Modify

jclass('JcPaymentTransactionInterfaceFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.business.user.commerce.money.payment.gateway.transaction', class).

jmethod('JcPaymentTransactionInterfaceFactory', s, jclinit, [],
    [nop,
        set(sf('JcPaymentTransactionInterfaceFactory', 'instance'), new('JcPaymentTransactionInterfaceFactory', []))]).

    
jmethod('JcPaymentTransactionInterfaceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPaymentTransactionInterfaceFactory', 'instance'))]).

    
jmethod('JcPaymentTransactionInterfaceFactory', s, jnew, [],
    [ret(alloc('JcPaymentTransactionInterfaceFactory', jinit_JcPaymentTransactionInterfaceFactory, [], false))]).

jmethod('JcPaymentTransactionInterfaceFactory', i, jinit_JcPaymentTransactionInterfaceFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcPaymentTransactionInterfaceFactory', i, jm_getInstance, [l_orderReview],
    [nop,
        try([
            local(l_gatewayName, send(l_orderReview, jm_getPaymentMethod, [])),
            if(ne(l_gatewayName, null), [
                local(l_paymentType, send(scall('JcPaymentTypeUtil', jm_getInstance, []), jm_get, [l_gatewayName])),
                local(l_paymentTransactionInterfaceFactoryInterface, send(l_paymentType, jm_getPaymentTransactionInterfaceFactoryInterface, [])),
                local(l_paymentTransactionInterface, send(l_paymentTransactionInterfaceFactoryInterface, jm_getInstance, [l_orderReview])),
                ret(l_paymentTransactionInterface)], []),
            throw(new('JcException', [cat(str(cat(str("Failed to create PaymentTransactionInterface: "), str("GatewayName is: "))), str(l_gatewayName))]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PAYMENTERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate test data", this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            throw(l_e)])], none)]).

