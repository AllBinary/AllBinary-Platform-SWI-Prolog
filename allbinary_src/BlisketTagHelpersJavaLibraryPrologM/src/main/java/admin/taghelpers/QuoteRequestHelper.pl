% Generated Code Do Not Modify

jclass('JcQuoteRequestHelper', 'JcModifyTable', [], [f_logUtil = null, f_weblisketSession = null, f_storeFrontInterface = null, f_quoteRequest = null], [], 'admin.taghelpers', class).

jmethod('JcQuoteRequestHelper', s, jclinit, [],
    [nop,
        do(scall('JcModifyTable', jclinit, []))]).

    
jmethod('JcQuoteRequestHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcQuoteRequestHelper', jinit_JcQuoteRequestHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcQuoteRequestHelper', i, jinit_JcQuoteRequestHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcModifyTable', jinit_JcModifyTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_request, send(l_pageContext, jm_getRequest, [])),
        set(fld(this, f_weblisketSession), new('JcWeblisketSession', [l_hashMap, l_pageContext])),
        set(fld(this, f_quoteRequest), new('JcQuoteRequest', [send(fld(this, f_weblisketSession), jm_getUserName, []), l_request])),
        local(l_storeName, send(l_hashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        if(ne(l_storeName, null), [
            set(fld(this, f_storeFrontInterface), scall('JcStoreFrontFactory', jm_getInstance, [l_storeName]))], [])]).

    
jmethod('JcQuoteRequestHelper', i, jm_isValid, [],
    [nop,
        ret(send(fld(this, f_quoteRequest), jm_isValid, []))]).

    
jmethod('JcQuoteRequestHelper', i, jm_validationInfo, [],
    [nop,
        ret(send(fld(this, f_quoteRequest), jm_validationInfo, []))]).

    
jmethod('JcQuoteRequestHelper', i, jm_insert, [],
    [nop,
        try([
            local(l_values, send(fld(this, f_quoteRequest), jm_toVector, [])),
            do(send(send(scall('JcQuoteRequestEntityFactory', jm_getInstance, []), jm_getQuoteRequestEntityInstance, []), jm_insert, [l_values])),
            local(l_success, "New QuoteRequest Successfully added to the QuoteRequest Table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "add()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to add QuoteRequest"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "add()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcQuoteRequestHelper', i, jm_update, [],
    [nop,
        try([
            local(l_values, send(fld(this, f_quoteRequest), jm_toHashMap, [])),
            do(send(send(scall('JcQuoteRequestEntityFactory', jm_getInstance, []), jm_getQuoteRequestEntityInstance, []), jm_update, [send(fld(this, f_quoteRequest), jm_getUserName, []), l_values])),
            local(l_success, "New QuoteRequest Successfully updated"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "update()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to update QuoteRequest"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcQuoteRequestHelper', i, jm_delete, [],
    [nop,
        ret(fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED))]).

