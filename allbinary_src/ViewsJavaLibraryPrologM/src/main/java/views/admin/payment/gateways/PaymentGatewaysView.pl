% Generated Code Do Not Modify

jclass('JcPaymentGatewaysView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_PaymentGatewaysView = null, f_paymentGatewayVector = null], [], 'views.admin.payment.gateways', class).

jmethod('JcPaymentGatewaysView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcPaymentGatewaysView', s, jnew, [l_transformInfoInterface, l_gatewayVector],
    [ret(alloc('JcPaymentGatewaysView', jinit_JcPaymentGatewaysView, [l_transformInfoInterface, l_gatewayVector], false))]).

jmethod('JcPaymentGatewaysView', i, jinit_JcPaymentGatewaysView, [l_transformInfoInterface, l_gatewayVector],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_PaymentGatewaysView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_paymentGatewayVector), l_gatewayVector)]).

    
jmethod('JcPaymentGatewaysView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_storeName, send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])),
            local(l_paymentGatewaysNode, send(l_document, jm_createElement, [sf('JcPaymentGatewaysData', 'NAME')])),
            local(l_size, send(fld(this, f_paymentGatewayVector), jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_paymentType, send(fld(this, f_paymentGatewayVector), jm_get, [l_index])),
                local(l_hashMap, send(l_paymentType, jm_toHashMap, [])),
                do(send(l_hashMap, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_DEFAULT), send(send(send(scall('JcPaymentTypeUtil', jm_getInstance, []), jm_getDefault, [l_storeName]), jm_getBasicPaymentType, []), jm_getName, [])])),
                local(l_paymentGatewayNode, scall('JcModDomHelper', jm_createNodeWithValueNodes, [l_document, send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, []), l_hashMap])),
                do(send(l_paymentGatewaysNode, jm_appendChild, [l_paymentGatewayNode]))]),
            ret(l_paymentGatewaysNode)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_PaymentGatewaysView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcPaymentGatewaysView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcPaymentGatewaysView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            local(l_error, "Failed to view payment gateways"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_PaymentGatewaysView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            ret(l_error)])], none)]).

