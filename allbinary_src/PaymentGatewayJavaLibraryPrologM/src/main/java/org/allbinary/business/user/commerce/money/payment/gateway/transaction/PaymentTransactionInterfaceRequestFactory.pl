% Generated Code Do Not Modify

jclass('JcPaymentTransactionInterfaceRequestFactory', 'JObject', [], [f_logUtil = null, f_commonStrings = null], ['instance' = null], 'org.allbinary.business.user.commerce.money.payment.gateway.transaction', class).

jmethod('JcPaymentTransactionInterfaceRequestFactory', s, jclinit, [],
    [nop,
        set(sf('JcPaymentTransactionInterfaceRequestFactory', 'instance'), new('JcPaymentTransactionInterfaceRequestFactory', []))]).

    
jmethod('JcPaymentTransactionInterfaceRequestFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPaymentTransactionInterfaceRequestFactory', 'instance'))]).

    
jmethod('JcPaymentTransactionInterfaceRequestFactory', s, jnew, [],
    [ret(alloc('JcPaymentTransactionInterfaceRequestFactory', jinit_JcPaymentTransactionInterfaceRequestFactory, [], false))]).

jmethod('JcPaymentTransactionInterfaceRequestFactory', i, jinit_JcPaymentTransactionInterfaceRequestFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcPaymentTransactionInterfaceRequestFactory', i, jm_getInstance, [l_transformInfoInterface],
    [nop,
        try([
            local(l_httpTransformInfoInterface, l_transformInfoInterface),
            local(l_pageContext, send(l_httpTransformInfoInterface, jm_getPageContext, [])),
            local(l_httpServletRequest, send(l_pageContext, jm_getRequest, [])),
            local(l_command, send(l_httpServletRequest, jm_getParameter, [sf('JcGLOBALS2', 'ADMINCOMMAND')])),
            if(and(ne(l_command, null), eq(send(l_command, jm_compareTo, [sf('JcGLOBALS2', 'AUTHORIZEFORMEVALBODYONERROR')]), 0)), [
                ret(send(this, jm_generateFromTestData, [l_transformInfoInterface]))], [
                local(l_propertiesHashMap, send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, [])),
                local(l_weblisketSession, new('JcWeblisketSession', [l_propertiesHashMap, l_pageContext])),
                local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(l_weblisketSession, jm_getStoreName, [])])),
                local(l_order, send(l_weblisketSession, jm_getOrder, [])),
                local(l_orderId, send(l_order, jm_getId, [])),
                local(l_orderHistoryEntityInterface, scall('JcOrderHistoryEntityFactory', jm_getInstance, [])),
                local(l_orderReview, send(l_orderHistoryEntityInterface, jm_getOrder, [l_orderId])),
                local(l_orderPaymentInfo, send(l_orderReview, jm_getPaymentInfo, [])),
                do(send(l_orderPaymentInfo, jm_setTransactionType, [send(fld(scall('JcTransactionTypeFactory', jm_getInstance, []), f_SALE), jm_toString, [])])),
                do(send(l_orderPaymentInfo, jm_setTenderType, [send(fld(scall('JcTenderTypeFactory', jm_getInstance, []), f_CREDITCARD), jm_toString, [])])),
                do(send(l_orderReview, jm_setPaymentInfo, [l_orderPaymentInfo])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PAYMENT)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [send(l_orderReview, jm_getId, []), this, "getPaymentTransactionInterface()"]))], []),
                local(l_paymentTransactionInterface, send(scall('JcPaymentTransactionInterfaceFactory', jm_getInstance, []), jm_getInstance, [l_orderReview])),
                ret(l_paymentTransactionInterface)])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PAYMENTERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getPaymentTransactionInterface()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcPaymentTransactionInterfaceRequestFactory', i, jm_generateFromTestData, [l_transformInfoInterface],
    [nop,
        try([
            local(l_httpTransformInfoInterface, l_transformInfoInterface),
            local(l_propertiesHashMap, send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, [])),
            local(l_pageContext, send(l_httpTransformInfoInterface, jm_getPageContext, [])),
            local(l_weblisketSession, new('JcWeblisketSession', [l_propertiesHashMap, l_pageContext])),
            local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(l_weblisketSession, jm_getStoreName, [])])),
            local(l_httpServletRequest, send(l_pageContext, jm_getRequest, [])),
            local(l_gatewayName, send(l_weblisketSession, jm_getPaymentMethod, [])),
            if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_gatewayName]), [
                set(l_gatewayName, send(l_httpServletRequest, jm_getParameter, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, [])]))], []),
            local(l_transactionType, send(l_httpServletRequest, jm_getParameter, [sf('JcPaymentData', 'TRANSACTIONTYPE')])),
            local(l_tenderType, send(l_httpServletRequest, jm_getParameter, [sf('JcPaymentData', 'TENDERTYPE')])),
            local(l_payment, new('JcPayment', [])),
            do(send(l_payment, jm_setTransactionType, [l_transactionType])),
            do(send(l_payment, jm_setTenderType, [l_tenderType])),
            local(l_orderReview, new('JcOrderHistory', [new('JcBasket', [])])),
            do(send(l_orderReview, jm_setStoreName, [send(l_storeFrontInterface, jm_getName, [])])),
            do(send(l_orderReview, jm_setPaymentMethod, [l_gatewayName])),
            do(send(l_orderReview, jm_setUserName, ["testing"])),
            local(l_orderId, send(l_httpServletRequest, jm_getParameter, ["orderNumber"])),
            if(or(eq(l_orderId, null), eq(send(l_orderId, jm_compareTo, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]), 0)), [
                set(l_orderId, send(new('JcOrderIdGenerator', []), jm_getNext, [])),
                do(send(l_orderReview, jm_setId, [l_orderId])),
                local(l_account, send(l_httpServletRequest, jm_getParameter, ["account"])),
                local(l_expirationDate, send(l_httpServletRequest, jm_getParameter, ["expirationDate"])),
                local(l_checkNumber, send(l_httpServletRequest, jm_getParameter, ["checkNumber"])),
                local(l_driversLicense, send(l_httpServletRequest, jm_getParameter, ["driversLicense"])),
                local(l_magneticInkCheckReader, send(l_httpServletRequest, jm_getParameter, ["magneticInkCheckReader"])),
                local(l_aba, send(l_httpServletRequest, jm_getParameter, ["aba"])),
                local(l_accountType, send(l_httpServletRequest, jm_getParameter, ["accountType"])),
                local(l_name, send(l_httpServletRequest, jm_getParameter, ["name"])),
                do(send(l_payment, jm_setName, [l_name])),
                do(send(l_payment, jm_setNumber, [l_account])),
                do(send(l_payment, jm_setExpiration, [l_expirationDate])),
                do(send(l_payment, jm_setCheckNumber, [l_checkNumber])),
                do(send(l_payment, jm_setDriversLicense, [l_driversLicense])),
                do(send(l_payment, jm_setMagneticInkCheckReader, [l_magneticInkCheckReader])),
                do(send(l_payment, jm_setAba, [l_aba])),
                do(send(l_payment, jm_setAccountType, [l_accountType])),
                local(l_street, send(l_httpServletRequest, jm_getParameter, ["street"])),
                local(l_city, send(l_httpServletRequest, jm_getParameter, ["city"])),
                local(l_state, send(l_httpServletRequest, jm_getParameter, ["state"])),
                local(l_zip, send(l_httpServletRequest, jm_getParameter, ["zip"])),
                local(l_streetAddress, new('JcStreetAddress', [])),
                do(send(l_streetAddress, jm_setName, [l_name])),
                do(send(l_streetAddress, jm_setStreet, [l_street])),
                do(send(l_streetAddress, jm_setCity, [l_city])),
                do(send(l_streetAddress, jm_setState, [l_state])),
                do(send(l_streetAddress, jm_setCode, [l_zip])),
                local(l_email, send(l_httpServletRequest, jm_getParameter, ["email"])),
                local(l_amount, send(l_httpServletRequest, jm_getParameter, ["amount"])),
                do(send(l_orderReview, jm_setTotal, [new('JcMoney', [l_amount])])),
                do(send(l_orderReview, jm_setBillingAddress, [l_streetAddress]))], [
                do(send(l_orderReview, jm_setId, [l_orderId]))]),
            do(send(l_orderReview, jm_setPaymentInfo, [l_payment])),
            local(l_paymentTransactionInterface, send(scall('JcPaymentTransactionInterfaceFactory', jm_getInstance, []), jm_getInstance, [l_orderReview])),
            ret(l_paymentTransactionInterface)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PAYMENTERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "generatePaymentTransactionInterfaceFromTestData()", l_e]))], []),
            throw(l_e)])], none)]).

