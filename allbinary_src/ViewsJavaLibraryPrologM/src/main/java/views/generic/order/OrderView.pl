% Generated Code Do Not Modify

jclass('JcOrderView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_OrderView = null, f_request = null, f_order = null, f_orderHistory = null, f_basketReview = null], [], 'views.generic.order', class).

jmethod('JcOrderView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcOrderView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcOrderView', jinit_JcOrderView, [l_transformInfoInterface], false))]).

jmethod('JcOrderView', i, jinit_JcOrderView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_OrderView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_request), send(send(this, jm_getPageContext, []), jm_getRequest, [])),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcOrderView', i, jm_getFormData, [],
    [nop,
        local(l_id, send(fld(this, f_request), jm_getParameter, [sf('JcOrderData', 'ID')])),
        if(eq(l_id, null), [
            set(l_id, send(send(send(this, jm_getWeblisketSession, []), jm_getOrder, []), jm_getId, []))], []),
        set(fld(this, f_order), new('JcOrder', [new('JcBasket', [])])),
        do(send(fld(this, f_order), jm_setId, [l_id]))]).

    
jmethod('JcOrderView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_orderHistoryNode, send(fld(this, f_orderHistory), jm_toXmlNode, [l_document])),
            local(l_node, send(l_document, jm_createElement, [send(fld(this, f_orderHistory), jm_getPaymentMethod, [])])),
            do(send(l_orderHistoryNode, jm_appendChild, [send(fld(this, f_basketReview), jm_toXmlNode, [l_document])])),
            do(send(l_node, jm_appendChild, [l_orderHistoryNode])),
            ret(l_node)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_OrderView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcOrderView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcOrderView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_OrderView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

