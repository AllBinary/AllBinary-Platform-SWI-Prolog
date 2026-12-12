% Generated Code Do Not Modify

jclass('JcOrderItemsRequestHelper', 'JcTagHelper', [], [f_logUtil = null, f_request = null, f_id = null, f_groupId = null, f_status = null], [], 'admin.taghelpers', class).

jmethod('JcOrderItemsRequestHelper', s, jclinit, [],
    [nop,
        do(scall('JcTagHelper', jclinit, []))]).

    
jmethod('JcOrderItemsRequestHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcOrderItemsRequestHelper', jinit_JcOrderItemsRequestHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcOrderItemsRequestHelper', i, jinit_JcOrderItemsRequestHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTagHelper', jinit_JcTagHelper, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcOrderItemsRequestHelper', i, jm_getFormData, [],
    [nop,
        set(fld(this, f_id), send(fld(this, f_request), jm_getParameter, [sf('JcOrderData', 'ID')])),
        set(fld(this, f_groupId), send(fld(this, f_request), jm_getParameter, [sf('JcShippingMethodData', 'GROUP')])),
        set(fld(this, f_status), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'STATUS')]))]).

    
jmethod('JcOrderItemsRequestHelper', i, jm_setOrderStatus, [l_newStatus],
    [nop,
        try([
            if(eq(l_newStatus, null), [
                set(l_newStatus, fld(this, f_status))], []),
            local(l_success, cat(str("Status successfully set to: "), str(l_newStatus))),
            do(send(scall('JcOrderItemsEntityFactory', jm_getInstance, []), jm_setStatus, [fld(this, f_id), fld(this, f_groupId), l_newStatus])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "setOrderStatus(newStatus)"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to view order table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setOrderStatus(newStatus)", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcOrderItemsRequestHelper', i, jm_setOrderStatus, [],
    [nop,
        try([
            local(l_success, cat(str("Status successfully set to: "), str(fld(this, f_status)))),
            do(send(scall('JcOrderItemsEntityFactory', jm_getInstance, []), jm_setStatus, [fld(this, f_id), fld(this, f_groupId), fld(this, f_status)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "setOrderStatus(newStatus)"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to view order table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setOrderStatus(newStatus)", l_e]))], []),
            ret(l_error)])], none)]).

