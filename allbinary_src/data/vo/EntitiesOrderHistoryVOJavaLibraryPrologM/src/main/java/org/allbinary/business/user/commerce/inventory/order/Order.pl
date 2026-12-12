% Generated Code Do Not Modify

jclass('JcOrder', 'JObject', ['JcOrderInterface', 'JcSerializable'], [f_basket = null, f_paymentMethod = null, f_shippingType = null, f_storeName = null, f_special = null, f_id = null, f_userComment = null, f_userCancelComment = null, f_storeComment = null, f_storeCancelComment = null], [], 'org.allbinary.business.user.commerce.inventory.order', class).

jmethod('JcOrder', s, jclinit, [],
    [nop]).

    
jmethod('JcOrder', s, jnew, [l_basket],
    [ret(alloc('JcOrder', jinit_JcOrder, [l_basket], false))]).

jmethod('JcOrder', i, jinit_JcOrder, [l_basket],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_basket), l_basket),
        set(fld(this, f_id), null),
        set(fld(this, f_shippingType), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcOrder', s, jnew, [l_storeName, l_basket, l_id, l_shippingType, l_special, l_paymentMethod],
    [ret(alloc('JcOrder', jinit_JcOrder, [l_storeName, l_basket, l_id, l_shippingType, l_special, l_paymentMethod], false))]).

jmethod('JcOrder', i, jinit_JcOrder, [l_storeName, l_basket, l_id, l_shippingType, l_special, l_paymentMethod],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_storeName), l_storeName),
        set(fld(this, f_basket), l_basket),
        set(fld(this, f_id), l_id),
        set(fld(this, f_shippingType), l_shippingType),
        set(fld(this, f_special), l_special),
        set(fld(this, f_paymentMethod), l_paymentMethod)]).

    
jmethod('JcOrder', i, jm_isIdValid, [],
    [nop,
        if(or(or(or(eq(send(this, jm_getId, []), null), eq(send(send(this, jm_getId, []), jm_compareTo, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]), 0)), cmp(gt, send(send(this, jm_getId, []), jm_length, []), sf('JcOrderHistoryData', 'MAXIDLEN'))), not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isNumber, [send(this, jm_getId, [])]))), [
            ret(false)], []),
        ret(true)]).

    
jmethod('JcOrder', i, jm_isValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcOrder', i, jm_getIdValidationInfo, [],
    [nop,
        local(l_EMPTY_STRING, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        if(or(or(or(eq(send(this, jm_getId, []), null), eq(send(send(this, jm_getId, []), jm_compareTo, [l_EMPTY_STRING]), 0)), cmp(gt, send(send(this, jm_getId, []), jm_length, []), sf('JcOrderHistoryData', 'MAXIDLEN'))), not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isNumber, [send(this, jm_getId, [])]))), [
            ret(cat(str(cat(str("Please enter a valid order Id < "), str(sf('JcOrderHistoryData', 'MAXIDLEN')))), str(" digits in length.<br>")))], []),
        ret(l_EMPTY_STRING)]).

    
jmethod('JcOrder', i, jm_setShippingMethod, [l_shippingType],
    [nop,
        set(fld(this, f_shippingType), l_shippingType)]).

    
jmethod('JcOrder', i, jm_setPaymentMethod, [l_value],
    [nop,
        set(fld(this, f_paymentMethod), l_value)]).

    
jmethod('JcOrder', i, jm_setSpecial, [l_special],
    [nop,
        set(fld(this, f_special), l_special)]).

    
jmethod('JcOrder', i, jm_setId, [l_value],
    [nop,
        set(fld(this, f_id), l_value)]).

    
jmethod('JcOrder', i, jm_setStoreName, [l_value],
    [nop,
        set(fld(this, f_storeName), l_value)]).

    
jmethod('JcOrder', i, jm_setUserComments, [l_value],
    [nop,
        set(fld(this, f_userComment), l_value)]).

    
jmethod('JcOrder', i, jm_setUserCancelComments, [l_value],
    [nop,
        set(fld(this, f_userCancelComment), l_value)]).

    
jmethod('JcOrder', i, jm_setStoreComments, [l_value],
    [nop,
        set(fld(this, f_storeComment), l_value)]).

    
jmethod('JcOrder', i, jm_setStoreCancelComments, [l_value],
    [nop,
        set(fld(this, f_storeCancelComment), l_value)]).

    
jmethod('JcOrder', i, jm_getBasket, [],
    [nop,
        ret(fld(this, f_basket))]).

    
jmethod('JcOrder', i, jm_getShippingMethod, [],
    [nop,
        ret(fld(this, f_shippingType))]).

    
jmethod('JcOrder', i, jm_getPaymentMethod, [],
    [nop,
        ret(fld(this, f_paymentMethod))]).

    
jmethod('JcOrder', i, jm_getSpecial, [],
    [nop,
        ret(fld(this, f_special))]).

    
jmethod('JcOrder', i, jm_getId, [],
    [nop,
        ret(fld(this, f_id))]).

    
jmethod('JcOrder', i, jm_getStoreName, [],
    [nop,
        ret(fld(this, f_storeName))]).

    
jmethod('JcOrder', i, jm_getUserComments, [],
    [nop,
        ret(fld(this, f_userComment))]).

    
jmethod('JcOrder', i, jm_getUserCancelComments, [],
    [nop,
        ret(fld(this, f_userCancelComment))]).

    
jmethod('JcOrder', i, jm_getStoreComments, [],
    [nop,
        ret(fld(this, f_storeComment))]).

    
jmethod('JcOrder', i, jm_getStoreCancelComments, [],
    [nop,
        ret(fld(this, f_storeCancelComment))]).

    
jmethod('JcOrder', i, jm_reviewOrder, [l_paymentMethod],
    [nop,
        ret("Create your own Order.reviewOrder")]).

    
jmethod('JcOrder', i, jm_viewOrder, [l_paymentMethod],
    [nop,
        ret("Create your own Order.viewOrder")]).

    
jmethod('JcOrder', i, jm_emailOrder, [l_userName, l_paymentMethod, l_storeFrontInterface],
    [nop,
        ret("Create your own Order.emailOrder")]).

    
jmethod('JcOrder', i, jm_toHashMapOrder, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcPaymentData', 'METHOD'), fld(this, f_paymentMethod)])),
        do(send(l_hashMap, jm_put, [sf('JcShippingMethodData', 'NAME'), fld(this, f_shippingType)])),
        do(send(l_hashMap, jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), fld(this, f_storeName)])),
        do(send(l_hashMap, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_SPECIAL), fld(this, f_special)])),
        do(send(l_hashMap, jm_put, [sf('JcOrderData', 'ID'), fld(this, f_id)])),
        do(send(l_hashMap, jm_put, [sf('JcOrderData', 'CUSTOMERCOMMENT'), fld(this, f_userComment)])),
        do(send(l_hashMap, jm_put, [sf('JcOrderData', 'CUSTOMERCANCELCOMMENT'), fld(this, f_userCancelComment)])),
        do(send(l_hashMap, jm_put, [sf('JcOrderData', 'STORECOMMENT'), fld(this, f_storeComment)])),
        do(send(l_hashMap, jm_put, [sf('JcOrderData', 'STORECANCELCOMMENT'), fld(this, f_storeCancelComment)])),
        ret(l_hashMap)]).

    
jmethod('JcOrder', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_hashMap, send(this, jm_toHashMapOrder, [])),
        local(l_keySet, send(l_hashMap, jm_keySet, [])),
        local(l_keyArray, send(l_keySet, jm_toArray, [])),
        local(l_size, alen(l_keyArray)),
        local(l_node, send(l_document, jm_createElement, [sf('JcOrderData', 'ORDER')])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_name, idx(l_keyArray, l_i)),
            local(l_value, send(l_hashMap, jm_get, [l_name])),
            set(l_value, send(scall('JcStringUtil', jm_getInstance, []), jm_getNonNull, [l_value])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, l_name, l_value])]))]),
        ret(l_node)]).

