% Generated Code Do Not Modify

jclass('JcPaymentGatewayComponent', 'JcHttpStoreComponentView', [], [f_logUtil_PaymentGatewayComponent = null, f_paymentGatewayInterface = null], [], 'views.admin.payment.gateway', class).

jmethod('JcPaymentGatewayComponent', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcPaymentGatewayComponent', s, jnew, [l_transformInfoInterface, l_paymentGatewayInterface],
    [ret(alloc('JcPaymentGatewayComponent', jinit_JcPaymentGatewayComponent, [l_transformInfoInterface, l_paymentGatewayInterface], false))]).

jmethod('JcPaymentGatewayComponent', i, jinit_JcPaymentGatewayComponent, [l_transformInfoInterface, l_paymentGatewayInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_PaymentGatewayComponent), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_paymentGatewayInterface), l_paymentGatewayInterface)]).

    
jmethod('JcPaymentGatewayComponent', i, jm_addDomNodeInterfaces, [],
    [nop,
        local(l_paymentType, send(scall('JcBasicPaymentTypeUtil', jm_getInstance, []), jm_get, [send(fld(this, f_paymentGatewayInterface), jm_getName, [])])),
        local(l_paymentGatewayDomNodeFactoryInterface, send(l_paymentType, jm_getPaymentGatewayDomNodeFactoryInterface, [])),
        local(l_domNodeInterface, send(l_paymentGatewayDomNodeFactoryInterface, jm_getInstance, [fld(this, f_paymentGatewayInterface)])),
        do(send(this, jm_addDomNodeInterface, [l_domNodeInterface]))]).

    
jmethod('JcPaymentGatewayComponent', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            local(l_error, "Failed to view payment gateway"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_PaymentGatewayComponent), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            ret(l_error)])], none)]).

