% Generated Code Do Not Modify

jclass('JcTransactionResultEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.user.commerce.money.payment.transaction', class).

jmethod('JcTransactionResultEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcTransactionResultEntityFactory', 'instance'), new('JcTransactionResultEntityFactory', []))]).

    
jmethod('JcTransactionResultEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransactionResultEntityFactory', 'instance'))]).

    
jmethod('JcTransactionResultEntityFactory', s, jnew, [],
    [ret(alloc('JcTransactionResultEntityFactory', jinit_JcTransactionResultEntityFactory, [], false))]).

jmethod('JcTransactionResultEntityFactory', i, jinit_JcTransactionResultEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTransactionResultEntityFactory', i, jm_getTransactionResultEntityInstance, [],
    [nop,
        try([
            ret(new('JcTransactionResultEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

