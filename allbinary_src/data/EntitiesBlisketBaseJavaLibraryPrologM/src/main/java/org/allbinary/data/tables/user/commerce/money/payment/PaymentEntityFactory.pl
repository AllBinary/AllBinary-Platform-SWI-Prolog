% Generated Code Do Not Modify

jclass('JcPaymentEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.user.commerce.money.payment', class).

jmethod('JcPaymentEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcPaymentEntityFactory', 'instance'), new('JcPaymentEntityFactory', []))]).

    
jmethod('JcPaymentEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPaymentEntityFactory', 'instance'))]).

    
jmethod('JcPaymentEntityFactory', s, jnew, [],
    [ret(alloc('JcPaymentEntityFactory', jinit_JcPaymentEntityFactory, [], false))]).

jmethod('JcPaymentEntityFactory', i, jinit_JcPaymentEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcPaymentEntityFactory', i, jm_getPaymentEntityInstance, [],
    [nop,
        try([
            ret(new('JcPaymentEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

