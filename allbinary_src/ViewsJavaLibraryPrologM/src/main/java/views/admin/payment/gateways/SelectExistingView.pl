% Generated Code Do Not Modify

jclass('JcSelectExistingView', 'JcPaymentGatewayViewAbstract', [], [f_logUtil_SelectExistingView = null], [], 'views.admin.payment.gateways', class).

jmethod('JcSelectExistingView', s, jclinit, [],
    [nop,
        do(scall('JcPaymentGatewayViewAbstract', jclinit, []))]).

    
jmethod('JcSelectExistingView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcSelectExistingView', jinit_JcSelectExistingView, [l_transformInfoInterface], false))]).

jmethod('JcSelectExistingView', i, jinit_JcSelectExistingView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcPaymentGatewayViewAbstract', jinit_JcPaymentGatewayViewAbstract, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_SelectExistingView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcSelectExistingView', i, jm_view, [],
    [nop,
        try([
            local(l_paymentGatewayEntityInterface, scall('JcPaymentGatewayEntityFactory', jm_getInstance, [])),
            local(l_existingGateways, send(l_paymentGatewayEntityInterface, jm_findPaymentTypeVectorByStore, [send(send(this, jm_getPaymentGatewayPrimaryKey, []), jm_getStoreName, [])])),
            ret(send(new('JcPaymentGatewaysView', [send(this, jm_getTransformInfoInterface, []), l_existingGateways]), jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_SelectExistingView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view", l_e]))], []),
            throw(l_e)])], none)]).

