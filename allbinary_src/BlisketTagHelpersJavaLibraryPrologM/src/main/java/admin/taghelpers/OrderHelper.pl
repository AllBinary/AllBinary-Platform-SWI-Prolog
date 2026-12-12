% Generated Code Do Not Modify

jclass('JcOrderHelper', 'JcTagHelper', [], [f_logUtil = null, f_weblisketSession = null, f_storeFrontInterface = null, f_propertiesHashMap = null, f_pageContext = null, f_request = null], [], 'admin.taghelpers', class).

jmethod('JcOrderHelper', s, jclinit, [],
    [nop,
        do(scall('JcTagHelper', jclinit, []))]).

    
jmethod('JcOrderHelper', s, jnew, [l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcOrderHelper', jinit_JcOrderHelper, [l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcOrderHelper', i, jinit_JcOrderHelper, [l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTagHelper', jinit_JcTagHelper, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_propertiesHashMap), l_propertiesHashMap),
        set(fld(this, f_pageContext), l_pageContext),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
        local(l_storeName, send(l_propertiesHashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_storeName])), [
            set(fld(this, f_storeFrontInterface), scall('JcStoreFrontFactory', jm_getInstance, [l_storeName]))], []),
        set(fld(this, f_weblisketSession), new('JcWeblisketSession', [fld(this, f_propertiesHashMap), fld(this, f_pageContext)]))]).

    
jmethod('JcOrderHelper', i, jm_setPaymentGateway, [],
    [nop,
        try([
            local(l_paymentGatewayBoolean, false),
            local(l_orderInterface, send(fld(this, f_weblisketSession), jm_getOrder, [])),
            local(l_requestPaymentGateway, send(fld(this, f_request), jm_getParameter, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, [])])),
            if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_requestPaymentGateway])), [
                do(send(fld(this, f_weblisketSession), jm_setPaymentMethod, [l_requestPaymentGateway])),
                do(send(l_orderInterface, jm_setPaymentMethod, [l_requestPaymentGateway])),
                set(l_paymentGatewayBoolean, true)], []),
            local(l_paymentGatewayEntityInterface, scall('JcPaymentGatewayEntityFactory', jm_getInstance, [])),
            local(l_paymentTypeVector, send(l_paymentGatewayEntityInterface, jm_findPaymentTypeVectorByStore, [send(fld(this, f_weblisketSession), jm_getStoreName, [])])),
            if(eq(send(l_paymentTypeVector, jm_size, []), 1), [
                local(l_paymentType, send(l_paymentTypeVector, jm_get, [0])),
                local(l_paymentGatewayInterface, send(l_paymentGatewayEntityInterface, jm_getPaymentGatewayInterface, [send(fld(this, f_weblisketSession), jm_getStoreName, []), l_paymentType])),
                local(l_paymentGateway, send(l_paymentGatewayInterface, jm_getName, [])),
                do(send(fld(this, f_weblisketSession), jm_setPaymentMethod, [l_paymentGateway])),
                do(send(l_orderInterface, jm_setPaymentMethod, [l_paymentGateway])),
                set(l_paymentGatewayBoolean, true)], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Successfully set PaymentGateway Order: "])),
                do(send(l_stringBuffer, jm_append, [send(l_orderInterface, jm_getId, [])])),
                do(send(l_stringBuffer, jm_append, [" to: "])),
                do(send(l_stringBuffer, jm_append, [send(l_orderInterface, jm_getPaymentMethod, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "setPaymentGateway()"]))], []),
            ret(l_paymentGatewayBoolean)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Failed to set PaymentGateway for Order: "])),
                try([
                    local(l_orderInterface, send(fld(this, f_weblisketSession), jm_getOrder, [])),
                    if(ne(l_orderInterface, null), [
                        do(send(l_stringBuffer, jm_append, [send(l_orderInterface, jm_getId, [])])),
                        do(send(l_stringBuffer, jm_append, [" to: "])),
                        do(send(l_stringBuffer, jm_append, [send(l_orderInterface, jm_getPaymentMethod, [])]))], [])], [c(['JcException'], l_ex, [
                    do(send(l_stringBuffer, jm_append, [" Exception Getting"]))])], none),
                do(send(fld(this, f_logUtil), jm_put, [send(l_stringBuffer, jm_toString, []), this, "setPaymentGateway()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcOrderHelper', i, jm_process, [],
    [nop,
        try([
            local(l_order, send(fld(this, f_weblisketSession), jm_getOrder, [])),
            do(send(l_order, jm_setStoreName, [send(fld(this, f_storeFrontInterface), jm_getName, [])])),
            local(l_result, send(scall('JcOrderProcessorUtil', jm_getInstance, []), jm_process, [send(fld(this, f_weblisketSession), jm_getUserName, []), l_order])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Successfully Processed Order: "), str(l_result)), this, "processOrder()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Failed to Process Order: "])),
            try([
                do(send(l_stringBuffer, jm_append, [send(send(fld(this, f_weblisketSession), jm_getOrder, []), jm_getId, [])]))], [c(['JcException'], l_ex, [
                do(send(l_stringBuffer, jm_append, [" Exception Getting Id"]))])], none),
            local(l_error, send(l_stringBuffer, jm_toString, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))], []),
            ret(l_error)])], none)]).

