% Generated Code Do Not Modify

jclass('JcOrderHistoryHelper', 'JcTagHelper', [], [f_logUtil = null, f_weblisketSession = null, f_storeFrontInterface = null, f_propertiesHashMap = null, f_pageContext = null, f_request = null, f_streetAddress = null, f_id = null, f_groupId = null, f_status = null, f_newStatus = null], [], 'taghelpers', class).

jmethod('JcOrderHistoryHelper', s, jclinit, [],
    [nop,
        do(scall('JcTagHelper', jclinit, []))]).

    
jmethod('JcOrderHistoryHelper', s, jnew, [l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcOrderHistoryHelper', jinit_JcOrderHistoryHelper, [l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcOrderHistoryHelper', i, jinit_JcOrderHistoryHelper, [l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTagHelper', jinit_JcTagHelper, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_propertiesHashMap), l_propertiesHashMap),
        set(fld(this, f_pageContext), l_pageContext),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
        local(l_storeName, send(l_propertiesHashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        set(fld(this, f_newStatus), send(l_propertiesHashMap, jm_get, [sf('JcOrderHistoryData', 'STATUS')])),
        if(ne(l_storeName, null), [
            set(fld(this, f_storeFrontInterface), scall('JcStoreFrontFactory', jm_getInstance, [l_storeName]))], []),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcOrderHistoryHelper', i, jm_getFormData, [],
    [nop,
        set(fld(this, f_id), send(fld(this, f_request), jm_getParameter, [sf('JcOrderData', 'ID')])),
        set(fld(this, f_groupId), send(fld(this, f_request), jm_getParameter, [sf('JcShippingMethodData', 'GROUP')])),
        if(eq(fld(this, f_newStatus), null), [
            set(fld(this, f_newStatus), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'STATUS')]))], [])]).

    
jmethod('JcOrderHistoryHelper', i, jm_setOrderStatus, [],
    [nop,
        try([
            local(l_success, cat(str("Status successfully set to: "), str(fld(this, f_status)))),
            local(l_orderReviewInterface, scall('JcOrderHistoryFactory', jm_getInstance, [fld(this, f_id)])),
            local(l_status, send(l_orderReviewInterface, jm_getStatus, [])),
            if(eq(send(l_status, jm_compareTo, [sf('JcOrderHistoryData', 'CANCELLED')]), 0), [
                ret(cat(str(cat(str("Order "), str(fld(this, f_id)))), str(" Already Cancelled<br/>")))], [
                if(eq(send(l_status, jm_compareTo, [sf('JcOrderHistoryData', 'SHIPPED')]), 0), [
                ret(cat(str(cat(str("Order "), str(fld(this, f_id)))), str(" Already Shipped. You can't cancel a shipped order.<br/>")))], [
                if(eq(send(l_status, jm_compareTo, [sf('JcOrderHistoryData', 'PREPROCESSING')]), 0), [
                ret(cat(str(cat(str("Order "), str(fld(this, f_id)))), str(" has been cancelled.<br/>")))], [
                if(eq(send(l_status, jm_compareTo, [sf('JcOrderHistoryData', 'PARTIALLYSHIPPED')]), 0), [
                ret(cat(str(cat(str("Order "), str(fld(this, f_id)))), str(" Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>")))], [
                if(eq(send(l_status, jm_compareTo, [sf('JcOrderHistoryData', 'PROCESSING')]), 0), [
                local(l_orderHistoryEntityInterface, scall('JcOrderHistoryEntityFactory', jm_getInstance, [])),
                do(send(l_orderHistoryEntityInterface, jm_setStatus, [fld(this, f_id), fld(this, f_newStatus)])),
                ret(cat(str(cat(str("Order "), str(fld(this, f_id)))), str(" has been cancelled.<br/>")))], [])])])])]),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "setOrderStatus()"]))], []),
            ret("Error Setting Order Status")], [c(['JcException'], l_e, [
            local(l_error, "Failed to set order status"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setOrderStatus()", l_e]))], []),
            ret(cat(str(cat(str(cat(str(cat(str(l_error), str("<br/>"))), str("Exception: "))), str(l_e))), str("<br/>")))])], none)]).

