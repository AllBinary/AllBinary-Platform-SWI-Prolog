% Generated Code Do Not Modify

jclass('JcUserNameOrderHistoryView', 'JcHttpStoreComponentView', ['JcValidationComponentInterface', 'JcDomNodeInterface'], [f_logUtil_UserNameOrderHistoryView = null, f_request = null, f_userName = null, f_shipped = null, f_partiallyShipped = null, f_processing = null, f_preprocessing = null, f_cancelled = null, f_ON = null], [], 'views.admin.orderhistory', class).

jmethod('JcUserNameOrderHistoryView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcUserNameOrderHistoryView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcUserNameOrderHistoryView', jinit_JcUserNameOrderHistoryView, [l_transformInfoInterface], false))]).

jmethod('JcUserNameOrderHistoryView', i, jinit_JcUserNameOrderHistoryView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_UserNameOrderHistoryView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_ON), "on"),
        set(fld(this, f_request), send(send(this, jm_getPageContext, []), jm_getRequest, [])),
        set(fld(this, f_userName), send(fld(this, f_request), jm_getParameter, [sf('JcUserData', 'USERNAME')])),
        set(fld(this, f_preprocessing), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'PREPROCESSINGNAME')])),
        set(fld(this, f_shipped), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'SHIPPEDNAME')])),
        set(fld(this, f_partiallyShipped), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'PARTIALLYSHIPPEDNAME')])),
        set(fld(this, f_processing), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'PROCESSINGNAME')])),
        set(fld(this, f_cancelled), send(fld(this, f_request), jm_getParameter, [sf('JcOrderHistoryData', 'CANCELLEDNAME')]))]).

    
jmethod('JcUserNameOrderHistoryView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcUserNameOrderHistoryView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_UserNameOrderHistoryView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcUserNameOrderHistoryView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_node, send(l_document, jm_createElement, [sf('JcOrderData', 'ORDERS')])),
            local(l_orderHistoryEntity, new('JcOrderHistoryEntity', [])),
            local(l_orderReviewVector, send(l_orderHistoryEntity, jm_getOrders, [fld(this, f_userName)])),
            local(l_size, send(l_orderReviewVector, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_orderHistory, send(l_orderReviewVector, jm_get, [l_index])),
                local(l_orderHistoryNode, send(l_orderHistory, jm_toXmlNode, [l_document])),
                local(l_orderNode, send(l_document, jm_createElement, [send(l_orderHistory, jm_getPaymentMethod, [])])),
                do(send(l_node, jm_appendChild, [send(l_orderHistory, jm_toXmlNode, [l_document])]))]),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_UserNameOrderHistoryView), jm_putF, ["Attempt to View a users order history", this, "view"]))], []),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcOrderHistoryData', 'PREPROCESSINGNAME'), sf('JcOrderHistoryData', 'PREPROCESSING')])])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcOrderHistoryData', 'PROCESSINGNAME'), sf('JcOrderHistoryData', 'PROCESSING')])])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcOrderHistoryData', 'CANCELLEDNAME'), sf('JcOrderHistoryData', 'CANCELLED')])])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcOrderHistoryData', 'PARTIALLYSHIPPEDNAME'), sf('JcOrderHistoryData', 'PARTIALLYSHIPPED')])])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcOrderHistoryData', 'SHIPPEDNAME'), sf('JcOrderHistoryData', 'SHIPPED')])])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcGLOBALS2', 'VIEWNAME'), sf('JcGLOBALS2', 'VIEW')])])),
            ret(l_node)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_UserNameOrderHistoryView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcUserNameOrderHistoryView', i, jm_isValid, [],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_UserNameOrderHistoryView), jm_putF, ["Started", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
        if(eq(send(scall('JcUserName', jm_getInstance, []), jm_isValid, [fld(this, f_userName)]), true), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcUserNameOrderHistoryView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcUserNameOrderHistoryView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcUserNameOrderHistoryView', i, jm_validationInfo, [],
    [nop,
        if(eq(fld(this, f_userName), null), [
            ret("No User Name Specified<br />")], []),
        if(eq(send(scall('JcUserName', jm_getInstance, []), jm_isValid, [fld(this, f_userName)]), false), [
            ret("Invalid User Name<br />")], []),
        ret("Unknown Error<br />")]).

    
jmethod('JcUserNameOrderHistoryView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcHttpStoreComponentView', jm_getTransformInfoInterface, []))]).

