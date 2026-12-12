% Generated Code Do Not Modify

jclass('JcValidationView', 'JcMiniBasketView', ['JcValidationComponentInterface'], [], [], 'views.generic.basket.mini', class).

jmethod('JcValidationView', s, jclinit, [],
    [nop,
        do(scall('JcMiniBasketView', jclinit, []))]).

    
jmethod('JcValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcValidationView', jinit_JcValidationView, [l_transformInfoInterface], false))]).

jmethod('JcValidationView', i, jinit_JcValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcMiniBasketView', jinit_JcMiniBasketView, [l_transformInfoInterface]))]).

    
jmethod('JcValidationView', i, jm_isValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcValidationView', i, jm_validationInfo, [],
    [nop,
        ret(sf('JcMESSAGES', 'CONTACTADMIN'))]).

    
jmethod('JcValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcMiniBasketView', jm_getTransformInfoInterface, []))]).

