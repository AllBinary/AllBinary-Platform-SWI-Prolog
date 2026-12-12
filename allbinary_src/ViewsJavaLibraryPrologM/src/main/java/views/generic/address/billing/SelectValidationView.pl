% Generated Code Do Not Modify

jclass('JcSelectValidationView', 'JcBillingAddressView', ['JcValidationComponentInterface'], [], [], 'views.generic.address.billing', class).

jmethod('JcSelectValidationView', s, jclinit, [],
    [nop,
        do(scall('JcBillingAddressView', jclinit, []))]).

    
jmethod('JcSelectValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcSelectValidationView', jinit_JcSelectValidationView, [l_transformInfoInterface], false))]).

jmethod('JcSelectValidationView', i, jinit_JcSelectValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcBillingAddressView', jinit_JcBillingAddressView, [l_transformInfoInterface]))]).

    
jmethod('JcSelectValidationView', i, jm_isValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcSelectValidationView', i, jm_validationInfo, [],
    [nop,
        ret(sf('JcMESSAGES', 'CONTACTADMIN'))]).

    
jmethod('JcSelectValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcSelectValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcSelectValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcBillingAddressView', jm_getTransformInfoInterface, []))]).

