% Generated Code Do Not Modify

jclass('JcDeleteValidationView', 'JcShippingAddressView', ['JcValidationComponentInterface'], [f_value = null], [], 'views.generic.address.shipping', class).

jmethod('JcDeleteValidationView', s, jclinit, [],
    [nop,
        do(scall('JcShippingAddressView', jclinit, []))]).

    
jmethod('JcDeleteValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcDeleteValidationView', jinit_JcDeleteValidationView, [l_transformInfoInterface], false))]).

jmethod('JcDeleteValidationView', i, jinit_JcDeleteValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcShippingAddressView', jinit_JcShippingAddressView, [l_transformInfoInterface])),
        local(l_httpTransformInfoInterface, send(this, jm_getTransformInfoInterface, [])),
        set(fld(this, f_value), send(send(send(l_httpTransformInfoInterface, jm_getPageContext, []), jm_getRequest, []), jm_getParameter, [sf('JcStreetAddressData', 'ID')]))]).

    
jmethod('JcDeleteValidationView', i, jm_isValid, [],
    [nop,
        if(ne(send(send(this, jm_getWeblisketSession, []), jm_getUserName, []), null), [
            ret(false)], []),
        local(l_billingAddressesEntity, new('JcShippingAddressesEntity', [send(send(this, jm_getWeblisketSession, []), jm_getUserName, [])])),
        set(fld(this, f_streetAddress), send(l_billingAddressesEntity, jm_get, [fld(this, f_value)])),
        if(eq(fld(this, f_streetAddress), null), [
            ret(false)], []),
        ret(send(fld(this, f_streetAddress), jm_isValid, []))]).

    
jmethod('JcDeleteValidationView', i, jm_validationInfo, [],
    [nop,
        ret(send(fld(this, f_streetAddress), jm_validationInfo, []))]).

    
jmethod('JcDeleteValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcDeleteValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcDeleteValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcShippingAddressView', jm_getTransformInfoInterface, []))]).

