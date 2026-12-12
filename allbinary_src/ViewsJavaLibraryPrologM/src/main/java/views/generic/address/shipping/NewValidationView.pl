% Generated Code Do Not Modify

jclass('JcNewValidationView', 'JcShippingAddressView', ['JcValidationComponentInterface'], [], [], 'views.generic.address.shipping', class).

jmethod('JcNewValidationView', s, jclinit, [],
    [nop,
        do(scall('JcShippingAddressView', jclinit, []))]).

    
jmethod('JcNewValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcNewValidationView', jinit_JcNewValidationView, [l_transformInfoInterface], false))]).

jmethod('JcNewValidationView', i, jinit_JcNewValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcShippingAddressView', jinit_JcShippingAddressView, [l_transformInfoInterface]))]).

    
jmethod('JcNewValidationView', i, jm_isValid, [],
    [nop,
        set(fld(this, f_streetAddress), new('JcStreetAddress', [])),
        ret(true)]).

    
jmethod('JcNewValidationView', i, jm_validationInfo, [],
    [nop,
        ret("Please contact the administrator.")]).

    
jmethod('JcNewValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNewValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcNewValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcShippingAddressView', jm_getTransformInfoInterface, []))]).

