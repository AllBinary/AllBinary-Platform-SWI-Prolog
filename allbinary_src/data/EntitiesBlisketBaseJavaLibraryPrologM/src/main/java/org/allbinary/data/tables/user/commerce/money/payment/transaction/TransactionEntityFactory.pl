% Generated Code Do Not Modify

jclass('JcTransactionEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.user.commerce.money.payment.transaction', class).

jmethod('JcTransactionEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcTransactionEntityFactory', 'instance'), new('JcTransactionEntityFactory', []))]).

    
jmethod('JcTransactionEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransactionEntityFactory', 'instance'))]).

    
jmethod('JcTransactionEntityFactory', s, jnew, [],
    [ret(alloc('JcTransactionEntityFactory', jinit_JcTransactionEntityFactory, [], false))]).

jmethod('JcTransactionEntityFactory', i, jinit_JcTransactionEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTransactionEntityFactory', i, jm_getTransactionEntityInstance, [],
    [nop,
        try([
            ret(new('JcTransactionEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

