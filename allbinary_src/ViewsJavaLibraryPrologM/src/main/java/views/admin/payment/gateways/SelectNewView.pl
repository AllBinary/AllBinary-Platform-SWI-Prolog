% Generated Code Do Not Modify

jclass('JcSelectNewView', 'JcPaymentGatewayViewAbstract', [], [f_logUtil_SelectNewView = null], [], 'views.admin.payment.gateways', class).

jmethod('JcSelectNewView', s, jclinit, [],
    [nop,
        do(scall('JcPaymentGatewayViewAbstract', jclinit, []))]).

    
jmethod('JcSelectNewView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcSelectNewView', jinit_JcSelectNewView, [l_transformInfoInterface], false))]).

jmethod('JcSelectNewView', i, jinit_JcSelectNewView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcPaymentGatewayViewAbstract', jinit_JcPaymentGatewayViewAbstract, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_SelectNewView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcSelectNewView', i, jm_view, [],
    [nop,
        try([
            local(l_paymentGatewayEntityInterface, scall('JcPaymentGatewayEntityFactory', jm_getInstance, [])),
            local(l_existingGateways, send(l_paymentGatewayEntityInterface, jm_findPaymentTypeVectorByStore, [send(send(this, jm_getPaymentGatewayPrimaryKey, []), jm_getStoreName, [])])),
            local(l_allGatewaysLessExisting, send(scall('JcBasicPaymentTypeUtil', jm_getInstance, []), jm_difference, [l_existingGateways])),
            ret(send(new('JcPaymentGatewaysView', [send(this, jm_getTransformInfoInterface, []), l_allGatewaysLessExisting]), jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_SelectNewView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view", l_e]))], []),
            throw(l_e)])], none)]).

