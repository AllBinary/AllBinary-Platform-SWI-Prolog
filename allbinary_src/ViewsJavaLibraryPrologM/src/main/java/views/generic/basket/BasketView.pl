% Generated Code Do Not Modify

jclass('JcBasketView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_BasketView = null, f_request = null], [], 'views.generic.basket', class).

jmethod('JcBasketView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcBasketView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcBasketView', jinit_JcBasketView, [l_transformInfoInterface], false))]).

jmethod('JcBasketView', i, jinit_JcBasketView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_BasketView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_request), send(send(this, jm_getPageContext, []), jm_getRequest, []))]).

    
jmethod('JcBasketView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_inventoryEntity, send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, [])),
            local(l_basketInterface, send(send(send(this, jm_getWeblisketSession, []), jm_getOrder, []), jm_getBasket, [])),
            local(l_basketNode, send(l_document, jm_createElement, [sf('JcBasketData', 'BASKET')])),
            local(l_itemsAndNumberInBasket, send(l_basketInterface, jm_getItems, [])),
            local(l_numberOfResults, 1),
            local(l_items, send(l_itemsAndNumberInBasket, jm_keySet, [])),
            local(l_productArray, send(l_items, jm_toArray, [])),
            local(l_size, alen(l_productArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_product, rt(newString, [idx(l_productArray, l_index)])),
                local(l_itemInterface, send(l_inventoryEntity, jm_getItem, [l_product])),
                if(ne(l_itemInterface, null), [
                    local(l_basicItemView, new('JcBasicItemView', [l_itemInterface, new('JcBasicArrayListD', [])])),
                    local(l_node, send(l_basicItemView, jm_toXmlNode, [l_document])),
                    local(l_numberInBasket, send(send(l_basketInterface, jm_getNumberOf, [l_product]), jm_toString, [])),
                    do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcBasketData', 'ITEMTOTALINBASKET'), l_numberInBasket])])),
                    local(l_itemPrice, send(l_itemInterface, jm_getPrice, [])),
                    local(l_itemTotal, new('JcMoney', [l_itemPrice])),
                    do(send(l_itemTotal, jm_multiply, [send(send(l_basketInterface, jm_getNumberOf, [l_product]), jm_intValue, [])])),
                    do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcBasketData', 'ITEMTOTAL'), send(l_itemTotal, jm_toString, [])])])),
                    do(send(l_basketNode, jm_appendChild, [l_node]))], [
                    do(send(fld(this, f_logUtil_BasketView), jm_putF, [cat(str("Product Failed: "), str(l_product)), this, "toXmlNode"]))]),
                do(pre(l_numberOfResults, i, 1))]),
            local(l_totalNumberNode, send(l_document, jm_createElement, [sf('JcSearchData', 'TOTAL_NUMBER_ITEMS')])),
            local(l_totalNumberTextNode, send(l_document, jm_createTextNode, [send(send(l_basketInterface, jm_getNumberOfItems, []), jm_toString, [])])),
            do(send(l_totalNumberNode, jm_appendChild, [l_totalNumberTextNode])),
            local(l_totalWeightNode, send(l_document, jm_createElement, [sf('JcBasketData', 'TOTALWEIGHT')])),
            local(l_totalWeightTextNode, send(l_document, jm_createTextNode, [send(send(l_basketInterface, jm_getTotalWeight, []), jm_toString, [])])),
            do(send(l_totalWeightNode, jm_appendChild, [l_totalWeightTextNode])),
            local(l_subTotalNode, send(l_document, jm_createElement, [sf('JcBasketData', 'SUBTOTAL')])),
            local(l_subTotalTextNode, send(l_document, jm_createTextNode, [send(send(l_basketInterface, jm_getSubTotal, []), jm_toString, [])])),
            do(send(l_subTotalNode, jm_appendChild, [l_subTotalTextNode])),
            do(send(l_basketNode, jm_appendChild, [l_totalNumberNode])),
            do(send(l_basketNode, jm_appendChild, [l_totalWeightNode])),
            do(send(l_basketNode, jm_appendChild, [l_subTotalNode])),
            ret(l_basketNode)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_BasketView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcBasketView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcBasketView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_BasketView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

