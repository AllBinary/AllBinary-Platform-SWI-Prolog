% Generated Code Do Not Modify

jclass('JcSetValidationView', 'JcBillingAddressView', ['JcValidationComponentInterface'], [], [], 'views.generic.address.billing', class).

jmethod('JcSetValidationView', s, jclinit, [],
    [nop,
        do(scall('JcBillingAddressView', jclinit, []))]).

    
jmethod('JcSetValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcSetValidationView', jinit_JcSetValidationView, [l_transformInfoInterface], false))]).

jmethod('JcSetValidationView', i, jinit_JcSetValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcBillingAddressView', jinit_JcBillingAddressView, [l_transformInfoInterface]))]).

    
jmethod('JcSetValidationView', i, jm_isValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcSetValidationView', i, jm_validationInfo, [],
    [nop,
        ret(sf('JcMESSAGES', 'CONTACTADMIN'))]).

    
jmethod('JcSetValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcSetValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcSetValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcBillingAddressView', jm_getTransformInfoInterface, []))]).

