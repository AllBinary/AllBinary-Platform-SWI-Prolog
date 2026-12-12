% Generated Code Do Not Modify

jclass('JcAddValidationView', 'JcBillingAddressView', ['JcValidationComponentInterface'], [], [], 'views.generic.address.billing', class).

jmethod('JcAddValidationView', s, jclinit, [],
    [nop,
        do(scall('JcBillingAddressView', jclinit, []))]).

    
jmethod('JcAddValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcAddValidationView', jinit_JcAddValidationView, [l_transformInfoInterface], false))]).

jmethod('JcAddValidationView', i, jinit_JcAddValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcBillingAddressView', jinit_JcBillingAddressView, [l_transformInfoInterface]))]).

    
jmethod('JcAddValidationView', i, jm_isValid, [],
    [nop,
        set(fld(this, f_streetAddress), new('JcStreetAddress', [send(this, jm_getRequest, [])])),
        if(eq(send(fld(this, f_streetAddress), jm_isValid, []), false), [
            ret(false)], []),
        ret(true)]).

    
jmethod('JcAddValidationView', i, jm_validationInfo, [],
    [nop,
        ret(send(fld(this, f_streetAddress), jm_validationInfo, []))]).

    
jmethod('JcAddValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcAddValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcAddValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcBillingAddressView', jm_getTransformInfoInterface, []))]).

