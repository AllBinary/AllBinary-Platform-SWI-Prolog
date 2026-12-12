% Generated Code Do Not Modify

jclass('JcPaymentFactory', 'JObject', [], [], [], 'org.allbinary.business.user.commerce.money.payment', class).

jmethod('JcPaymentFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcPaymentFactory', s, jnew, [],
    [ret(alloc('JcPaymentFactory', jinit_JcPaymentFactory, [], false))]).

jmethod('JcPaymentFactory', i, jinit_JcPaymentFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPaymentFactory', s, jm_getInstance, [l_request],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            ret(new('JcPayment', [l_request]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_FACTORYERROR)]), [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "PaymentFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

