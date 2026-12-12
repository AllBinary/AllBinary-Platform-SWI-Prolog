% Generated Code Do Not Modify

jclass('JcPaymentProcessorComponent', 'JcHttpStoreComponentView', [], [f_logUtil_PaymentProcessorComponent = null], [], 'views.admin.payment', class).

jmethod('JcPaymentProcessorComponent', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcPaymentProcessorComponent', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcPaymentProcessorComponent', jinit_JcPaymentProcessorComponent, [l_transformInfoInterface], false))]).

jmethod('JcPaymentProcessorComponent', i, jinit_JcPaymentProcessorComponent, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_PaymentProcessorComponent), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcPaymentProcessorComponent', i, jm_addDomNodeInterfaces, [],
    [nop,
        local(l_paymentProcessorInterface, send(scall('JcPaymentProcessorInterfaceFactory', jm_getInstance, []), jm_getInstance, [send(this, jm_getTransformInfoInterface, [])])),
        do(send(l_paymentProcessorInterface, jm_process, [])),
        local(l_httpTransformInfoInterface, send(this, jm_getTransformInfoInterface, [])),
        do(send(send(l_httpTransformInfoInterface, jm_getWeblisketSession, []), jm_removeBasket, [])),
        do(send(this, jm_addDomNodeInterface, [l_paymentProcessorInterface]))]).

    
jmethod('JcPaymentProcessorComponent', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_PaymentProcessorComponent), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

