% Generated Code Do Not Modify

jclass('JcPaymentGatewayViewAbstract', 'JcTransformInfoHttpComposite', [], [f_paymentGatewayPrimaryKey = null], [], 'views.admin.payment.gateway', class).

jmethod('JcPaymentGatewayViewAbstract', s, jclinit, [],
    [nop,
        do(scall('JcTransformInfoHttpComposite', jclinit, []))]).

    
jmethod('JcPaymentGatewayViewAbstract', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcPaymentGatewayViewAbstract', jinit_JcPaymentGatewayViewAbstract, [l_transformInfoInterface], false))]).

jmethod('JcPaymentGatewayViewAbstract', i, jinit_JcPaymentGatewayViewAbstract, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcTransformInfoHttpComposite', jinit_JcTransformInfoHttpComposite, [l_transformInfoInterface])),
        do(send(this, jm_getFormData, [send(send(this, jm_getPageContext, []), jm_getRequest, [])]))]).

    
jmethod('JcPaymentGatewayViewAbstract', i, jm_getFormData, [l_request],
    [nop,
        local(l_storeName, send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])),
        local(l_gatewayName, send(l_request, jm_getParameter, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, [])])),
        do(send(this, jm_setPaymentGatewayPrimaryKey, [new('JcPaymentGatewayPrimaryKey', [l_storeName, l_gatewayName])]))]).

    
jmethod('JcPaymentGatewayViewAbstract', i, jm_getPaymentGatewayPrimaryKey, [],
    [nop,
        ret(fld(this, f_paymentGatewayPrimaryKey))]).

    
jmethod('JcPaymentGatewayViewAbstract', i, jm_setPaymentGatewayPrimaryKey, [l_paymentGatewayPrimaryKey],
    [nop,
        set(fld(this, f_paymentGatewayPrimaryKey), l_paymentGatewayPrimaryKey)]).

