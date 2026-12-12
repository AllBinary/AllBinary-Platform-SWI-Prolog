% Generated Code Do Not Modify

jclass('JcGatewayValidationView', 'JcHttpStoreComponentView', ['JcValidationComponentInterface'], [], [], 'views.admin.payment.gateway', class).

jmethod('JcGatewayValidationView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcGatewayValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcGatewayValidationView', jinit_JcGatewayValidationView, [l_transformInfoInterface], false))]).

jmethod('JcGatewayValidationView', i, jinit_JcGatewayValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface]))]).

    
jmethod('JcGatewayValidationView', i, jm_isValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcGatewayValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcGatewayValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcGatewayValidationView', i, jm_validationInfo, [],
    [nop,
        throw(new('JcException', ["validationInfo"]))]).

    
jmethod('JcGatewayValidationView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcGatewayValidationView', i, jm_toXmlNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcGatewayValidationView', i, jm_view, [],
    [nop,
        ret(send(new('JcGatewayView', [send(this, jm_getTransformInfoInterface, [])]), jm_view, []))]).

    
jmethod('JcGatewayValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcHttpStoreComponentView', jm_getTransformInfoInterface, []))]).

