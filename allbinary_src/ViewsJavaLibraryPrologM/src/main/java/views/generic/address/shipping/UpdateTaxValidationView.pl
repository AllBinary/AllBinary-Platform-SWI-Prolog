% Generated Code Do Not Modify

jclass('JcUpdateTaxValidationView', 'JcShippingAddressView', ['JcValidationComponentInterface'], [], [], 'views.generic.address.shipping', class).

jmethod('JcUpdateTaxValidationView', s, jclinit, [],
    [nop,
        do(scall('JcShippingAddressView', jclinit, []))]).

    
jmethod('JcUpdateTaxValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcUpdateTaxValidationView', jinit_JcUpdateTaxValidationView, [l_transformInfoInterface], false))]).

jmethod('JcUpdateTaxValidationView', i, jinit_JcUpdateTaxValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcShippingAddressView', jinit_JcShippingAddressView, [l_transformInfoInterface]))]).

    
jmethod('JcUpdateTaxValidationView', i, jm_isValid, [],
    [nop,
        set(fld(this, f_streetAddress), new('JcStreetAddress', [send(this, jm_getRequest, [])])),
        local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])])),
        if(eq(send(send(scall('JcTaxFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), l_storeFrontInterface]), jm_isValid, [fld(this, f_streetAddress), l_storeFrontInterface]), false), [
            ret(false)], []),
        local(l_billingAddressesEntity, new('JcShippingAddressesEntity', [send(send(this, jm_getWeblisketSession, []), jm_getUserName, [])])),
        local(l_streetAddressList, send(l_billingAddressesEntity, jm_get, [])),
        if(eq(l_streetAddressList, null), [
            ret(false)], []),
        local(l_count, 0),
        local(l_size, send(l_streetAddressList, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_aStreetAddress, send(l_streetAddressList, jm_get, [l_index])),
            if(eq(send(send(l_aStreetAddress, jm_getName, []), jm_compareTo, [sf('JcShippingAddressData', 'TAX')]), 0), [
                do(pre(l_count, i, 1))], [])]),
        if(ne(l_count, 1), [
            ret(false)], []),
        ret(true)]).

    
jmethod('JcUpdateTaxValidationView', i, jm_validationInfo, [],
    [nop,
        ret("Unable to update tax location.")]).

    
jmethod('JcUpdateTaxValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcUpdateTaxValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcUpdateTaxValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcShippingAddressView', jm_getTransformInfoInterface, []))]).

