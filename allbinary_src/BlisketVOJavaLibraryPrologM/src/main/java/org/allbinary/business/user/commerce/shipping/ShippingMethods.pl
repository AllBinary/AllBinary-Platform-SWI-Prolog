% Generated Code Do Not Modify

jclass('JcShippingMethods', 'JObject', ['JcShippingMethodsInterface'], [f_logUtil = null, f_commonStrings = null, f_shippingVector = null, f_defaultShippingMethodInterface = null], [], 'org.allbinary.business.user.commerce.shipping', class).

jmethod('JcShippingMethods', s, jclinit, [],
    [nop]).

    
jmethod('JcShippingMethods', s, jnew, [l_abeClientInformation, l_storeFrontInterface],
    [ret(alloc('JcShippingMethods', jinit_JcShippingMethods, [l_abeClientInformation, l_storeFrontInterface], false))]).

jmethod('JcShippingMethods', i, jinit_JcShippingMethods, [l_abeClientInformation, l_storeFrontInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_defaultShippingMethodInterface), send(new('JcShippingMethodsFactory', [l_abeClientInformation, l_storeFrontInterface]), jm_getDefaultInstance, [])),
        set(fld(this, f_shippingVector), send(new('JcShippingMethodsFactory', [l_abeClientInformation, l_storeFrontInterface]), jm_getInstance, []))]).

    
jmethod('JcShippingMethods', i, jm_get, [],
    [nop,
        ret(fld(this, f_shippingVector))]).

    
jmethod('JcShippingMethods', i, jm_getShippingInterface, [l_name],
    [nop,
        local(l_shipping, null),
        local(l_size, send(fld(this, f_shippingVector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_shipping, send(fld(this, f_shippingVector), jm_get, [l_index])),
            if(eq(send(l_name, jm_compareTo, [send(l_shipping, jm_getName, [])]), 0), [
                ret(l_shipping)], [])]),
        local(l_error, cat(str("Error Finding Shipping: "), str(l_name))),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SHIPPINGERROR)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getShippingInterface(String name)"]))], []),
        throw(new('JcException', [l_error]))]).

    
jmethod('JcShippingMethods', i, jm_getDefault, [],
    [nop,
        ret(fld(this, f_defaultShippingMethodInterface))]).

