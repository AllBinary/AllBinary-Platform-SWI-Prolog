% Generated Code Do Not Modify

jclass('JcShippingAddressesEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.user.address.shipping', class).

jmethod('JcShippingAddressesEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcShippingAddressesEntityFactory', 'instance'), new('JcShippingAddressesEntityFactory', []))]).

    
jmethod('JcShippingAddressesEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcShippingAddressesEntityFactory', 'instance'))]).

    
jmethod('JcShippingAddressesEntityFactory', s, jnew, [],
    [ret(alloc('JcShippingAddressesEntityFactory', jinit_JcShippingAddressesEntityFactory, [], false))]).

jmethod('JcShippingAddressesEntityFactory', i, jinit_JcShippingAddressesEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcShippingAddressesEntityFactory', i, jm_getInstance, [l_userName],
    [nop,
        try([
            ret(new('JcShippingAddressesEntity', [l_userName]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "getShippingAddressesEntityInstance()", l_e]))], []),
            ret(null)])], none)]).

