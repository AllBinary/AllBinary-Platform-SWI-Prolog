% Generated Code Do Not Modify

jclass('JcMiniBasketView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_MiniBasketView = null], [], 'views.generic.basket.mini', class).

jmethod('JcMiniBasketView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcMiniBasketView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcMiniBasketView', jinit_JcMiniBasketView, [l_transformInfoInterface], false))]).

jmethod('JcMiniBasketView', i, jinit_JcMiniBasketView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_MiniBasketView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcMiniBasketView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_basketInterface, send(send(send(this, jm_getWeblisketSession, []), jm_getOrder, []), jm_getBasket, [])),
            local(l_basketNode, send(l_document, jm_createElement, [sf('JcBasketData', 'BASKET')])),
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
                do(send(fld(this, f_logUtil_MiniBasketView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcMiniBasketView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcMiniBasketView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_MiniBasketView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

