% Generated Code Do Not Modify

jclass('JcGatewayView', 'JcPaymentGatewayViewAbstract', [], [f_logUtil_GatewayView = null], [], 'views.admin.payment.gateway', class).

jmethod('JcGatewayView', s, jclinit, [],
    [nop,
        do(scall('JcPaymentGatewayViewAbstract', jclinit, []))]).

    
jmethod('JcGatewayView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcGatewayView', jinit_JcGatewayView, [l_transformInfoInterface], false))]).

jmethod('JcGatewayView', i, jinit_JcGatewayView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcPaymentGatewayViewAbstract', jinit_JcPaymentGatewayViewAbstract, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_GatewayView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcGatewayView', i, jm_getFormData, [l_request],
    [nop,
        do(sup(this, 'JcPaymentGatewayViewAbstract', jm_getFormData, [l_request])),
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [send(send(this, jm_getPaymentGatewayPrimaryKey, []), jm_getName, [])]), [
            do(send(send(this, jm_getPaymentGatewayPrimaryKey, []), jm_setName, [send(send(this, jm_getWeblisketSession, []), jm_getPaymentMethod, [])]))], [])]).

    
jmethod('JcGatewayView', i, jm_view, [],
    [nop,
        try([
            local(l_paymentGatewayInterface, send(scall('JcPaymentGatewayEntityFactory', jm_getInstance, []), jm_getPaymentGatewayInterface, [send(send(this, jm_getPaymentGatewayPrimaryKey, []), jm_getStoreName, []), send(scall('JcBasicPaymentTypeUtil', jm_getInstance, []), jm_get, [send(send(this, jm_getPaymentGatewayPrimaryKey, []), jm_getName, [])])])),
            ret(send(new('JcPaymentGatewayComponent', [send(this, jm_getTransformInfoInterface, []), l_paymentGatewayInterface]), jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_GatewayView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "edit()", l_e]))], []),
            throw(l_e)])], none)]).

