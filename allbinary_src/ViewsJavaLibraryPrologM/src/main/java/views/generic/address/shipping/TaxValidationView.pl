% Generated Code Do Not Modify

jclass('JcTaxValidationView', 'JcShippingAddressView', ['JcValidationComponentInterface'], [], [], 'views.generic.address.shipping', class).

jmethod('JcTaxValidationView', s, jclinit, [],
    [nop,
        do(scall('JcShippingAddressView', jclinit, []))]).

    
jmethod('JcTaxValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcTaxValidationView', jinit_JcTaxValidationView, [l_transformInfoInterface], false))]).

jmethod('JcTaxValidationView', i, jinit_JcTaxValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcShippingAddressView', jinit_JcShippingAddressView, [l_transformInfoInterface]))]).

    
jmethod('JcTaxValidationView', i, jm_isValid, [],
    [nop,
        local(l_billingAddressesEntity, new('JcShippingAddressesEntity', [send(send(this, jm_getWeblisketSession, []), jm_getUserName, [])])),
        local(l_streetAddressList, send(l_billingAddressesEntity, jm_get, [])),
        if(eq(l_streetAddressList, null), [
            ret(false)], []),
        local(l_size, send(l_streetAddressList, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_aStreetAddress, send(l_streetAddressList, jm_get, [l_index])),
            if(eq(send(send(l_aStreetAddress, jm_getName, []), jm_compareTo, [sf('JcShippingAddressData', 'TAX')]), 0), [
                set(fld(this, f_streetAddress), l_aStreetAddress),
                ret(true)], [])]),
        ret(false)]).

    
jmethod('JcTaxValidationView', i, jm_validationInfo, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcTaxValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcTaxValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcTaxValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcShippingAddressView', jm_getTransformInfoInterface, []))]).

