% Generated Code Do Not Modify

jclass('JcShippingHelper', 'JcTagHelper', [], [f_logUtil = null, f_weblisketSession = null, f_storeFrontInterface = null, f_propertiesHashMap = null, f_pageContext = null, f_request = null, f_shippingType = null], [], 'admin.taghelpers', class).

jmethod('JcShippingHelper', s, jclinit, [],
    [nop,
        do(scall('JcTagHelper', jclinit, []))]).

    
jmethod('JcShippingHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcShippingHelper', jinit_JcShippingHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcShippingHelper', i, jinit_JcShippingHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTagHelper', jinit_JcTagHelper, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_pageContext), l_pageContext),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
        local(l_storeName, send(l_hashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        if(ne(l_storeName, null), [
            set(fld(this, f_storeFrontInterface), scall('JcStoreFrontFactory', jm_getInstance, [l_storeName]))], []),
        set(fld(this, f_weblisketSession), new('JcWeblisketSession', [l_hashMap, l_pageContext])),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcShippingHelper', i, jm_getFormData, [],
    [nop,
        set(fld(this, f_shippingType), send(fld(this, f_request), jm_getParameter, [sf('JcShippingMethodData', 'NAME')]))]).

    
jmethod('JcShippingHelper', i, jm_setShippingType, [],
    [nop,
        try([
            local(l_success, "Successfully Set Shipping Type"),
            local(l_order, send(fld(this, f_weblisketSession), jm_getOrder, [])),
            do(send(l_order, jm_setShippingMethod, [fld(this, f_shippingType)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "setShippingType()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to view Shipping Type"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setShippingType()", l_e]))], []),
            ret(l_error)])], none)]).

