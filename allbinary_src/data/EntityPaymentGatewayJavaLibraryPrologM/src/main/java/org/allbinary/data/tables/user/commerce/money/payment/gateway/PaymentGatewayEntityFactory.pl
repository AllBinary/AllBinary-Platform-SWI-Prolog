% Generated Code Do Not Modify

jclass('JcPaymentGatewayEntityFactory', 'JObject', [], [], [], 'org.allbinary.data.tables.user.commerce.money.payment.gateway', class).

jmethod('JcPaymentGatewayEntityFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcPaymentGatewayEntityFactory', s, jnew, [],
    [ret(alloc('JcPaymentGatewayEntityFactory', jinit_JcPaymentGatewayEntityFactory, [], false))]).

jmethod('JcPaymentGatewayEntityFactory', i, jinit_JcPaymentGatewayEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPaymentGatewayEntityFactory', s, jm_getInstance, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            ret(new('JcPaymentGatewayEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "PaymentGatewayEntityFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            throw(l_e)])], none)]).

