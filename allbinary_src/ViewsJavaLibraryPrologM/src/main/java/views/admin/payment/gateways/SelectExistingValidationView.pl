% Generated Code Do Not Modify

jclass('JcSelectExistingValidationView', 'JcHttpStoreComponentView', ['JcValidationComponentInterface'], [], [], 'views.admin.payment.gateways', class).

jmethod('JcSelectExistingValidationView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcSelectExistingValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcSelectExistingValidationView', jinit_JcSelectExistingValidationView, [l_transformInfoInterface], false))]).

jmethod('JcSelectExistingValidationView', i, jinit_JcSelectExistingValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface]))]).

    
jmethod('JcSelectExistingValidationView', i, jm_isValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcSelectExistingValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcSelectExistingValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcSelectExistingValidationView', i, jm_validationInfo, [],
    [nop,
        throw(new('JcException', ["validationInfo"]))]).

    
jmethod('JcSelectExistingValidationView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcSelectExistingValidationView', i, jm_toXmlNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcSelectExistingValidationView', i, jm_view, [],
    [nop,
        ret(send(new('JcSelectExistingView', [send(this, jm_getTransformInfoInterface, [])]), jm_view, []))]).

    
jmethod('JcSelectExistingValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcHttpStoreComponentView', jm_getTransformInfoInterface, []))]).

