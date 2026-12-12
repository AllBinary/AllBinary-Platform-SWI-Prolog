% Generated Code Do Not Modify

jclass('JcBasketHelper', 'JcTagHelper', [], [f_logUtil = null, f_weblisketSession = null, f_storeFrontInterface = null, f_propertiesHashMap = null, f_pageContext = null, f_MAX = 0], [], 'admin.taghelpers', class).

jmethod('JcBasketHelper', s, jclinit, [],
    [nop,
        do(scall('JcTagHelper', jclinit, []))]).

    
jmethod('JcBasketHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcBasketHelper', jinit_JcBasketHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcBasketHelper', i, jinit_JcBasketHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTagHelper', jinit_JcTagHelper, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_MAX), 200),
        set(fld(this, f_propertiesHashMap), l_hashMap),
        set(fld(this, f_pageContext), l_pageContext),
        local(l_storeName, send(fld(this, f_propertiesHashMap), jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        if(ne(l_storeName, null), [
            set(fld(this, f_storeFrontInterface), scall('JcStoreFrontFactory', jm_getInstance, [l_storeName]))], []),
        set(fld(this, f_weblisketSession), new('JcWeblisketSession', [l_hashMap, l_pageContext]))]).

    
jmethod('JcBasketHelper', i, jm_isBasketEmpty, [],
    [nop,
        try([
            local(l_basket, send(send(fld(this, f_weblisketSession), jm_getOrder, []), jm_getBasket, [])),
            if(cmp(le, send(send(l_basket, jm_getNumberOfItems, []), jm_intValue, []), 0), [
                ret(true)], [
                ret(false)])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "isBasketEmpty()", l_e]))], []),
            ret(true)])], none)]).

