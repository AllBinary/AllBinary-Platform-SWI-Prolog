% Generated Code Do Not Modify

jclass('JcInventoryHelper', 'JcTagHelper', [], [f_logUtil = null, f_basicItemData = null, f_weblisketSession = null, f_response = null, f_request = null, f_streetAddress = null, f_id = null, f_searchRequest = null], [], 'taghelpers', class).

jmethod('JcInventoryHelper', s, jclinit, [],
    [nop,
        do(scall('JcTagHelper', jclinit, []))]).

    
jmethod('JcInventoryHelper', s, jnew, [l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcInventoryHelper', jinit_JcInventoryHelper, [l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcInventoryHelper', i, jinit_JcInventoryHelper, [l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTagHelper', jinit_JcTagHelper, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_response), send(l_pageContext, jm_getResponse, [])),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
        local(l_storeName, send(l_propertiesHashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        local(l_xslFile, send(l_propertiesHashMap, jm_get, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_TEMPLATEFILENAME)])),
        if(ne(l_storeName, null), [
            local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [l_storeName])),
            local(l_contentType, send(scall('JcAcceptableResponseGenerator', jm_getInstance, []), jm_get, [fld(this, f_request)])),
            local(l_searchParams, new('JcSearchParams', [fld(this, f_request)])),
            set(fld(this, f_searchRequest), new('JcSearchRequest', [l_storeFrontInterface, l_searchParams, l_xslFile, l_contentType, l_propertiesHashMap, l_pageContext]))], []),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcInventoryHelper', i, jm_getFormData, [],
    [nop,
        set(fld(this, f_id), send(fld(this, f_request), jm_getParameter, [fld(fld(this, f_basicItemData), f_ID)]))]).

    
jmethod('JcInventoryHelper', i, jm_viewSummary, [],
    [nop,
        try([
            local(l_inventoryViewSearchInterface, scall('JcInventoryViewFactory', jm_getInstance, [fld(this, f_searchRequest)])),
            local(l_result, send(l_inventoryViewSearchInterface, jm_getProduct, [fld(this, f_id)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Successfull Inventory View Summary", this, "viewSummary()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to View Summary"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "viewSummary()", l_e]))], []),
            ret(cat(str(cat(str(cat(str(cat(str(l_error), str("<br>"))), str("Exception: "))), str(l_e))), str("<br>")))])], none)]).

    
jmethod('JcInventoryHelper', i, jm_search, [],
    [nop,
        try([
            local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
            local(l_keywords, send(send(send(fld(this, f_searchRequest), jm_getParams, []), jm_get, []), jm_get, [fld(fld(this, f_basicItemData), f_KEYWORDS)])),
            if(or(eq(l_keywords, null), eq(send(l_keywords, jm_compareTo, [fld(l_stringUtil, f_EMPTY_STRING)]), 0)), [
                ret("Please enter a keyword in the search field above the Search button.")], []),
            local(l_inventoryViewSearchInterface, scall('JcInventoryViewFactory', jm_getInstance, [fld(this, f_searchRequest)])),
            local(l_result, send(l_inventoryViewSearchInterface, jm_searchSingleDynamicPage, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Successful Inventory Dynamic Search", this, "searchSingleDynamicPage()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to search Inventory by keyword"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "searchSingleDynamicPage()", l_e]))], []),
            ret(cat(str(cat(str(cat(str(cat(str(l_error), str("<br>"))), str("Exception: "))), str(l_e))), str("<br>")))])], none)]).

