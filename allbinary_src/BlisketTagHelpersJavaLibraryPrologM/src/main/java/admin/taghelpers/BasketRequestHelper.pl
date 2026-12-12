% Generated Code Do Not Modify

jclass('JcBasketRequestHelper', 'JcTagHelper', [], [f_logUtil = null, f_basicItemData = null, f_weblisketSession = null, f_storeFrontInterface = null, f_propertiesHashMap = null, f_pageContext = null, f_request = null, f_id = null, f_num = null, f_MAX = 0], [], 'admin.taghelpers', class).

jmethod('JcBasketRequestHelper', s, jclinit, [],
    [nop,
        do(scall('JcTagHelper', jclinit, []))]).

    
jmethod('JcBasketRequestHelper', s, jnew, [l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcBasketRequestHelper', jinit_JcBasketRequestHelper, [l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcBasketRequestHelper', i, jinit_JcBasketRequestHelper, [l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTagHelper', jinit_JcTagHelper, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_MAX), 200),
        set(fld(this, f_propertiesHashMap), l_propertiesHashMap),
        set(fld(this, f_pageContext), l_pageContext),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
        local(l_storeName, send(l_propertiesHashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        if(ne(l_storeName, null), [
            set(fld(this, f_storeFrontInterface), scall('JcStoreFrontFactory', jm_getInstance, [l_storeName]))], [
            set(fld(this, f_storeFrontInterface), new('JcStoreFront', []))]),
        set(fld(this, f_weblisketSession), new('JcWeblisketSession', [l_propertiesHashMap, l_pageContext])),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcBasketRequestHelper', i, jm_getFormData, [],
    [nop,
        set(fld(this, f_id), send(fld(this, f_request), jm_getParameter, [fld(fld(this, f_basicItemData), f_ID)])),
        set(fld(this, f_num), send(fld(this, f_request), jm_getParameter, [sf('JcBasketData', 'ITEMTOTALINBASKET')]))]).

    
jmethod('JcBasketRequestHelper', i, jm_addItemToBasket, [],
    [nop,
        try([
            if(and(ne(fld(this, f_id), null), ne(fld(this, f_num), null)), [
                local(l_basket, send(send(fld(this, f_weblisketSession), jm_getOrder, []), jm_getBasket, [])),
                if(eq(send(send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, []), jm_getItem, [fld(this, f_id)]), null), [
                    ret(false)], []),
                do(send(l_basket, jm_addItem, [fld(this, f_id), fld(this, f_num)]))], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Successfully added item to Basket", this, "addItemToBasket()"]))], []),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "addItemToBasket()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcBasketRequestHelper', i, jm_removeItemFromBasket, [],
    [nop,
        try([
            if(ne(fld(this, f_id), null), [
                local(l_basket, send(send(fld(this, f_weblisketSession), jm_getOrder, []), jm_getBasket, [])),
                do(send(l_basket, jm_removeItem, [fld(this, f_id)]))], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Successfully removed item from Basket", this, "removeItemFromBasket()"]))], []),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "removeItemFromBasket()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcBasketRequestHelper', i, jm_adjustBasket, [],
    [nop,
        try([
            local(l_basket, send(send(fld(this, f_weblisketSession), jm_getOrder, []), jm_getBasket, [])),
            if(and(ne(fld(this, f_id), null), ne(fld(this, f_num), null)), [
                do(send(l_basket, jm_adjustItem, [fld(this, f_id), fld(this, f_num)]))], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Successfull Adjusted Basket", this, "adjustBasket()"]))], []),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "adjustBasket()", l_e]))], []),
            ret(false)])], none)]).

