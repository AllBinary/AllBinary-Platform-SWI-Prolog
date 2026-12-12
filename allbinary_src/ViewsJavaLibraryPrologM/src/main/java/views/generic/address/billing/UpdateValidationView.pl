% Generated Code Do Not Modify

jclass('JcUpdateValidationView', 'JcBillingAddressView', ['JcValidationComponentInterface'], [], [], 'views.generic.address.billing', class).

jmethod('JcUpdateValidationView', s, jclinit, [],
    [nop,
        do(scall('JcBillingAddressView', jclinit, []))]).

    
jmethod('JcUpdateValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcUpdateValidationView', jinit_JcUpdateValidationView, [l_transformInfoInterface], false))]).

jmethod('JcUpdateValidationView', i, jinit_JcUpdateValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcBillingAddressView', jinit_JcBillingAddressView, [l_transformInfoInterface]))]).

    
jmethod('JcUpdateValidationView', i, jm_isValid, [],
    [nop,
        set(fld(this, f_streetAddress), new('JcStreetAddress', [send(this, jm_getRequest, [])])),
        if(eq(send(fld(this, f_streetAddress), jm_isValid, []), false), [
            ret(false)], []),
        ret(send(fld(this, f_streetAddress), jm_isValid, []))]).

    
jmethod('JcUpdateValidationView', i, jm_validationInfo, [],
    [nop,
        ret(send(fld(this, f_streetAddress), jm_validationInfo, []))]).

    
jmethod('JcUpdateValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcUpdateValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcUpdateValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcBillingAddressView', jm_getTransformInfoInterface, []))]).

