% Generated Code Do Not Modify

jclass('JcBillingAddressesEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.user.address.billing', class).

jmethod('JcBillingAddressesEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcBillingAddressesEntityFactory', 'instance'), new('JcBillingAddressesEntityFactory', []))]).

    
jmethod('JcBillingAddressesEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBillingAddressesEntityFactory', 'instance'))]).

    
jmethod('JcBillingAddressesEntityFactory', s, jnew, [],
    [ret(alloc('JcBillingAddressesEntityFactory', jinit_JcBillingAddressesEntityFactory, [], false))]).

jmethod('JcBillingAddressesEntityFactory', i, jinit_JcBillingAddressesEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcBillingAddressesEntityFactory', i, jm_getInstance, [l_userName],
    [nop,
        try([
            ret(new('JcBillingAddressesEntity', [l_userName]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

