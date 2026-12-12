% Generated Code Do Not Modify

jclass('JcOrderHistory', 'JcOrder', ['JcOrderHistoryInterface'], [f_userName = null, f_shippingAddress = null, f_billingAddress = null, f_payment = null, f_shipDate = null, f_orderDate = null, f_transDate = null, f_cancelDate = null, f_status = null, f_subTotal = null, f_shippingCost = null, f_taxes = null, f_total = null], [], 'org.allbinary.business.user.commerce.inventory.order', class).

jmethod('JcOrderHistory', s, jclinit, [],
    [nop,
        do(scall('JcOrder', jclinit, []))]).

    
jmethod('JcOrderHistory', s, jnew, [l_basketInterface],
    [ret(alloc('JcOrderHistory', jinit_JcOrderHistory, [l_basketInterface], false))]).

jmethod('JcOrderHistory', i, jinit_JcOrderHistory, [l_basketInterface],
    [nop,
        do(nv(this, 'JcOrder', jinit_JcOrder, [l_basketInterface]))]).

    
jmethod('JcOrderHistory', s, jnew, [l_basketInterface, l_orderHistory],
    [ret(alloc('JcOrderHistory', jinit_JcOrderHistory, [l_basketInterface, l_orderHistory], false))]).

jmethod('JcOrderHistory', i, jinit_JcOrderHistory, [l_basketInterface, l_orderHistory],
    [ret(overload(this, [jinit_JcOrderHistory__1, jinit_JcOrderHistory__2], [['L:JcBasketInterface', 'L:JcOrderHistory'], ['L:JcBasketInterface', 'L:JcHashMap']], [l_basketInterface, l_orderHistory]))]).

jmethod('JcOrderHistory', i, jinit_JcOrderHistory__1, [l_basketInterface, l_orderHistory],
    [nop,
        do(nv(this, 'JcOrder', jinit_JcOrder, [send(l_orderHistory, jm_getStoreName, []), l_basketInterface, send(l_orderHistory, jm_getId, []), send(l_orderHistory, jm_getShippingMethod, []), send(l_orderHistory, jm_getSpecial, []), send(l_orderHistory, jm_getPaymentMethod, [])])),
        set(fld(this, f_userName), send(l_orderHistory, jm_getUserName, [])),
        set(fld(this, f_shippingAddress), send(l_orderHistory, jm_getShippingAddress, [])),
        set(fld(this, f_billingAddress), send(l_orderHistory, jm_getBillingAddress, [])),
        set(fld(this, f_payment), send(l_orderHistory, jm_getPaymentInfo, [])),
        set(fld(this, f_shipDate), send(l_orderHistory, jm_getShipDate, [])),
        set(fld(this, f_orderDate), send(l_orderHistory, jm_getOrderDate, [])),
        set(fld(this, f_transDate), send(l_orderHistory, jm_getTransDate, [])),
        set(fld(this, f_cancelDate), send(l_orderHistory, jm_getCancelDate, [])),
        set(fld(this, f_status), send(l_orderHistory, jm_getStatus, [])),
        set(fld(this, f_subTotal), send(l_orderHistory, jm_getSubTotal, [])),
        set(fld(this, f_shippingCost), send(l_orderHistory, jm_getShippingCost, [])),
        set(fld(this, f_taxes), send(l_orderHistory, jm_getTaxes, [])),
        set(fld(this, f_total), send(l_orderHistory, jm_getTotal, [])),
        do(sup(this, 'JcOrder', jm_setUserComments, [send(l_orderHistory, jm_getUserComments, [])])),
        do(sup(this, 'JcOrder', jm_setUserCancelComments, [send(l_orderHistory, jm_getUserCancelComments, [])])),
        do(sup(this, 'JcOrder', jm_setStoreComments, [send(l_orderHistory, jm_getStoreComments, [])])),
        do(sup(this, 'JcOrder', jm_setStoreCancelComments, [send(l_orderHistory, jm_getStoreCancelComments, [])]))]).

    
jmethod('JcOrderHistory', i, jinit_JcOrderHistory__2, [l_basketInterface, l_orderHistoryHashMap],
    [nop,
        do(nv(this, 'JcOrder', jinit_JcOrder, [send(l_orderHistoryHashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)]), l_basketInterface, send(l_orderHistoryHashMap, jm_get, [sf('JcOrderData', 'ID')]), send(l_orderHistoryHashMap, jm_get, [sf('JcShippingMethodData', 'NAME')]), send(l_orderHistoryHashMap, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_SPECIAL)]), send(l_orderHistoryHashMap, jm_get, [sf('JcPaymentData', 'METHOD')])])),
        set(fld(this, f_shippingAddress), new('JcStreetAddress', [send(l_orderHistoryHashMap, jm_get, [sf('JcShippingAddressData', 'NAME')]), send(l_orderHistoryHashMap, jm_get, [sf('JcShippingAddressData', 'STREET')]), send(l_orderHistoryHashMap, jm_get, [sf('JcShippingAddressData', 'CITY')]), send(l_orderHistoryHashMap, jm_get, [sf('JcShippingAddressData', 'STATE')]), send(l_orderHistoryHashMap, jm_get, [sf('JcShippingAddressData', 'CODE')]), send(l_orderHistoryHashMap, jm_get, [sf('JcShippingAddressData', 'COUNTRY')])])),
        set(fld(this, f_billingAddress), new('JcStreetAddress', [send(l_orderHistoryHashMap, jm_get, [sf('JcBillingAddressData', 'NAME')]), send(l_orderHistoryHashMap, jm_get, [sf('JcBillingAddressData', 'STREET')]), send(l_orderHistoryHashMap, jm_get, [sf('JcBillingAddressData', 'CITY')]), send(l_orderHistoryHashMap, jm_get, [sf('JcBillingAddressData', 'STATE')]), send(l_orderHistoryHashMap, jm_get, [sf('JcBillingAddressData', 'CODE')]), send(l_orderHistoryHashMap, jm_get, [sf('JcBillingAddressData', 'COUNTRY')])])),
        set(fld(this, f_payment), new('JcPayment', [l_orderHistoryHashMap])),
        set(fld(this, f_userName), send(l_orderHistoryHashMap, jm_get, [sf('JcUserData', 'USERNAME')])),
        set(fld(this, f_orderDate), send(l_orderHistoryHashMap, jm_get, [sf('JcOrderHistoryData', 'ORDERDATE')])),
        set(fld(this, f_shipDate), send(l_orderHistoryHashMap, jm_get, [sf('JcOrderHistoryData', 'SHIPPEDDATE')])),
        set(fld(this, f_transDate), send(l_orderHistoryHashMap, jm_get, [sf('JcOrderHistoryData', 'TRANSDATE')])),
        set(fld(this, f_cancelDate), send(l_orderHistoryHashMap, jm_get, [sf('JcOrderHistoryData', 'CANCELDATE')])),
        set(fld(this, f_status), send(l_orderHistoryHashMap, jm_get, [sf('JcOrderHistoryData', 'STATUS')])),
        set(fld(this, f_subTotal), new('JcMoney', [send(l_orderHistoryHashMap, jm_get, [sf('JcOrderHistoryData', 'SUBTOTAL')])])),
        set(fld(this, f_total), new('JcMoney', [send(l_orderHistoryHashMap, jm_get, [sf('JcOrderHistoryData', 'TOTAL')])])),
        set(fld(this, f_shippingCost), new('JcMoney', [send(l_orderHistoryHashMap, jm_get, [sf('JcOrderHistoryData', 'SHIPPINGCOST')])])),
        set(fld(this, f_taxes), new('JcMoney', [send(l_orderHistoryHashMap, jm_get, [sf('JcOrderHistoryData', 'TAX')])])),
        do(sup(this, 'JcOrder', jm_setUserComments, [send(l_orderHistoryHashMap, jm_get, [sf('JcOrderData', 'CUSTOMERCOMMENT')])])),
        do(sup(this, 'JcOrder', jm_setUserCancelComments, [send(l_orderHistoryHashMap, jm_get, [sf('JcOrderData', 'CUSTOMERCANCELCOMMENT')])])),
        do(sup(this, 'JcOrder', jm_setStoreComments, [send(l_orderHistoryHashMap, jm_get, [sf('JcOrderData', 'STORECOMMENT')])])),
        do(sup(this, 'JcOrder', jm_setStoreCancelComments, [send(l_orderHistoryHashMap, jm_get, [sf('JcOrderData', 'STORECANCELCOMMENT')])]))]).

    
jmethod('JcOrderHistory', i, jm_setUserName, [l_value],
    [nop,
        set(fld(this, f_userName), l_value)]).

    
jmethod('JcOrderHistory', i, jm_setDefaultShippingAddress, [l_shippingAddress],
    [nop,
        set(fld(this, f_shippingAddress), l_shippingAddress)]).

    
jmethod('JcOrderHistory', i, jm_setBillingAddress, [l_billingAddress],
    [nop,
        set(fld(this, f_billingAddress), l_billingAddress)]).

    
jmethod('JcOrderHistory', i, jm_setPaymentInfo, [l_payment],
    [nop,
        set(fld(this, f_payment), l_payment)]).

    
jmethod('JcOrderHistory', i, jm_setShipDate, [l_value],
    [nop,
        set(fld(this, f_shipDate), l_value)]).

    
jmethod('JcOrderHistory', i, jm_setOrderDate, [l_value],
    [nop,
        set(fld(this, f_orderDate), l_value)]).

    
jmethod('JcOrderHistory', i, jm_setTransDate, [l_value],
    [nop,
        set(fld(this, f_transDate), l_value)]).

    
jmethod('JcOrderHistory', i, jm_setCancelDate, [l_value],
    [nop,
        set(fld(this, f_cancelDate), l_value)]).

    
jmethod('JcOrderHistory', i, jm_setStatus, [l_value],
    [nop,
        set(fld(this, f_status), l_value)]).

    
jmethod('JcOrderHistory', i, jm_setSubTotal, [l_value],
    [nop,
        set(fld(this, f_subTotal), l_value)]).

    
jmethod('JcOrderHistory', i, jm_setShippingCost, [l_value],
    [nop,
        set(fld(this, f_shippingCost), l_value)]).

    
jmethod('JcOrderHistory', i, jm_setTaxes, [l_value],
    [nop,
        set(fld(this, f_taxes), l_value)]).

    
jmethod('JcOrderHistory', i, jm_setTotal, [l_value],
    [nop,
        set(fld(this, f_total), l_value)]).

    
jmethod('JcOrderHistory', i, jm_getUserName, [],
    [nop,
        ret(fld(this, f_userName))]).

    
jmethod('JcOrderHistory', i, jm_getShippingAddress, [],
    [nop,
        ret(fld(this, f_shippingAddress))]).

    
jmethod('JcOrderHistory', i, jm_getBillingAddress, [],
    [nop,
        ret(fld(this, f_billingAddress))]).

    
jmethod('JcOrderHistory', i, jm_getPaymentInfo, [],
    [nop,
        ret(fld(this, f_payment))]).

    
jmethod('JcOrderHistory', i, jm_getShipDate, [],
    [nop,
        ret(fld(this, f_shipDate))]).

    
jmethod('JcOrderHistory', i, jm_getOrderDate, [],
    [nop,
        ret(fld(this, f_orderDate))]).

    
jmethod('JcOrderHistory', i, jm_getTransDate, [],
    [nop,
        ret(fld(this, f_transDate))]).

    
jmethod('JcOrderHistory', i, jm_getCancelDate, [],
    [nop,
        ret(fld(this, f_cancelDate))]).

    
jmethod('JcOrderHistory', i, jm_getStatus, [],
    [nop,
        ret(fld(this, f_status))]).

    
jmethod('JcOrderHistory', i, jm_getSubTotal, [],
    [nop,
        ret(fld(this, f_subTotal))]).

    
jmethod('JcOrderHistory', i, jm_getShippingCost, [],
    [nop,
        ret(fld(this, f_shippingCost))]).

    
jmethod('JcOrderHistory', i, jm_getTaxes, [],
    [nop,
        ret(fld(this, f_taxes))]).

    
jmethod('JcOrderHistory', i, jm_getTotal, [],
    [nop,
        ret(fld(this, f_total))]).

    
jmethod('JcOrderHistory', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcUserData', 'USERNAME'), fld(this, f_userName)])),
        do(send(l_hashMap, jm_put, [sf('JcOrderHistoryData', 'ORDERDATE'), fld(this, f_orderDate)])),
        do(send(l_hashMap, jm_put, [sf('JcOrderHistoryData', 'SHIPPEDDATE'), fld(this, f_shipDate)])),
        do(send(l_hashMap, jm_put, [sf('JcOrderHistoryData', 'TRANSDATE'), fld(this, f_transDate)])),
        do(send(l_hashMap, jm_put, [sf('JcOrderHistoryData', 'CANCELDATE'), fld(this, f_cancelDate)])),
        do(send(l_hashMap, jm_put, [sf('JcOrderHistoryData', 'ORDERDATEFORMATTED'), send(new('JcDate', [send(fld(this, f_orderDate), jm_longValue, [])]), jm_toString, [])])),
        do(send(l_hashMap, jm_put, [sf('JcOrderHistoryData', 'SHIPPEDDATEFORMATTED'), send(new('JcDate', [send(fld(this, f_shipDate), jm_longValue, [])]), jm_toString, [])])),
        do(send(l_hashMap, jm_put, [sf('JcOrderHistoryData', 'TRANSDATEFORMATTED'), send(new('JcDate', [send(fld(this, f_transDate), jm_longValue, [])]), jm_toString, [])])),
        do(send(l_hashMap, jm_put, [sf('JcOrderHistoryData', 'CANCELDATEFORMATTED'), send(new('JcDate', [send(fld(this, f_cancelDate), jm_longValue, [])]), jm_toString, [])])),
        do(send(l_hashMap, jm_put, [sf('JcOrderHistoryData', 'STATUS'), fld(this, f_status)])),
        do(send(l_hashMap, jm_put, [sf('JcOrderHistoryData', 'SUBTOTAL'), send(fld(this, f_subTotal), jm_toString, [])])),
        do(send(l_hashMap, jm_put, [sf('JcOrderHistoryData', 'TOTAL'), send(fld(this, f_total), jm_toString, [])])),
        do(send(l_hashMap, jm_put, [sf('JcOrderHistoryData', 'SHIPPINGCOST'), send(fld(this, f_shippingCost), jm_toString, [])])),
        do(send(l_hashMap, jm_put, [sf('JcOrderHistoryData', 'TAX'), send(fld(this, f_taxes), jm_toString, [])])),
        ret(l_hashMap)]).

    
jmethod('JcOrderHistory', i, jm_toXmlNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcOrder', jm_toXmlNode, [l_document]))], []),
        local(l_hashMap, send(this, jm_toHashMap, [])),
        local(l_keySet, send(l_hashMap, jm_keySet, [])),
        local(l_keyArray, send(l_keySet, jm_toArray, [])),
        local(l_size, alen(l_keyArray)),
        local(l_node, send(l_document, jm_createElement, [sf('JcOrderHistoryData', 'ORDERHISTORY')])),
        do(send(l_node, jm_appendChild, [sup(this, 'JcOrder', jm_toXmlNode, [l_document])])),
        local(l_billingAddressNode, send(l_document, jm_createElement, [sf('JcBillingAddressData', 'BILLINGADDRESS')])),
        do(send(l_billingAddressNode, jm_appendChild, [send(fld(this, f_billingAddress), jm_toXmlNode, [l_document])])),
        local(l_shippingAddressNode, send(l_document, jm_createElement, [sf('JcShippingAddressData', 'SHIPPINGADDRESS')])),
        do(send(l_shippingAddressNode, jm_appendChild, [send(fld(this, f_shippingAddress), jm_toXmlNode, [l_document])])),
        do(send(l_node, jm_appendChild, [l_billingAddressNode])),
        do(send(l_node, jm_appendChild, [l_shippingAddressNode])),
        do(send(l_node, jm_appendChild, [send(fld(this, f_payment), jm_toXmlNode, [l_document])])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_name, idx(l_keyArray, l_i)),
            local(l_value, send(l_hashMap, jm_get, [l_name])),
            set(l_value, send(scall('JcStringUtil', jm_getInstance, []), jm_getNonNull, [l_value])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, l_name, l_value])]))]),
        ret(l_node)]).

    
jmethod('JcOrderHistory', i, jm_getPaymentMethod, [],
    [nop,
        ret(sup(this, 'JcOrder', jm_getPaymentMethod, []))]).

