% Generated Code Do Not Modify

jclass('JcSelectNewValidationView', 'JcHttpStoreComponentView', ['JcValidationComponentInterface'], [], [], 'views.admin.payment.gateways', class).

jmethod('JcSelectNewValidationView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcSelectNewValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcSelectNewValidationView', jinit_JcSelectNewValidationView, [l_transformInfoInterface], false))]).

jmethod('JcSelectNewValidationView', i, jinit_JcSelectNewValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface]))]).

    
jmethod('JcSelectNewValidationView', i, jm_isValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcSelectNewValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcSelectNewValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcSelectNewValidationView', i, jm_validationInfo, [],
    [nop,
        throw(new('JcException', ["validationInfo"]))]).

    
jmethod('JcSelectNewValidationView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcSelectNewValidationView', i, jm_toXmlNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcSelectNewValidationView', i, jm_view, [],
    [nop,
        ret(send(new('JcSelectNewView', [send(this, jm_getTransformInfoInterface, [])]), jm_view, []))]).

    
jmethod('JcSelectNewValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcHttpStoreComponentView', jm_getTransformInfoInterface, []))]).

