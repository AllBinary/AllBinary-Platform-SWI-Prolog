% Generated Code Do Not Modify

jclass('JcValidationView', 'JcShippingAddressesView', ['JcValidationComponentInterface'], [], [], 'views.generic.address.shipping', class).

jmethod('JcValidationView', s, jclinit, [],
    [nop,
        do(scall('JcShippingAddressesView', jclinit, []))]).

    
jmethod('JcValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcValidationView', jinit_JcValidationView, [l_transformInfoInterface], false))]).

jmethod('JcValidationView', i, jinit_JcValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcShippingAddressesView', jinit_JcShippingAddressesView, [l_transformInfoInterface]))]).

    
jmethod('JcValidationView', i, jm_isValid, [],
    [nop,
        local(l_billingAddressesEntity, new('JcShippingAddressesEntity', [send(send(this, jm_getWeblisketSession, []), jm_getUserName, [])])),
        set(fld(this, f_streetAddressList), send(l_billingAddressesEntity, jm_get, [])),
        if(eq(fld(this, f_streetAddressList), null), [
            ret(false)], []),
        local(l_size, send(fld(this, f_streetAddressList), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_streetAddress, send(fld(this, f_streetAddressList), jm_get, [l_index])),
            if(eq(send(l_streetAddress, jm_isValid, []), false), [
                do(send(fld(this, f_streetAddressList), jm_remove, [l_streetAddress]))], [])]),
        if(cmp(lt, send(fld(this, f_streetAddressList), jm_size, []), 1), [
            ret(false)], []),
        ret(true)]).

    
jmethod('JcValidationView', i, jm_validationInfo, [],
    [nop,
        ret("No Shipping Addresses to display.<br />")]).

    
jmethod('JcValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcShippingAddressesView', jm_getTransformInfoInterface, []))]).

