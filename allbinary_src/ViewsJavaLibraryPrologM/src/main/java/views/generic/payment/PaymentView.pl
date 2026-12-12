% Generated Code Do Not Modify

jclass('JcPaymentView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_PaymentView = null], [], 'views.generic.payment', class).

jmethod('JcPaymentView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcPaymentView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcPaymentView', jinit_JcPaymentView, [l_transformInfoInterface], false))]).

jmethod('JcPaymentView', i, jinit_JcPaymentView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_PaymentView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcPaymentView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_paymentNode, send(l_document, jm_createElement, [sf('JcPaymentData', 'PAYMENT')])),
            do(send(l_document, jm_appendChild, [l_paymentNode])),
            local(l_paymentVector, send(send(scall('JcPaymentEntityFactory', jm_getInstance, []), jm_getPaymentEntityInstance, []), jm_get, [send(send(this, jm_getWeblisketSession, []), jm_getUserName, [])])),
            local(l_size, send(l_paymentVector, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_payment, send(l_paymentVector, jm_get, [l_index])),
                do(send(l_paymentNode, jm_appendChild, [send(l_payment, jm_toXmlNode, [l_document])]))]),
            ret(l_paymentNode)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_PaymentView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcPaymentView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcPaymentView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            local(l_error, "Failed to view Payment"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_PaymentView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            ret(l_error)])], none)]).

