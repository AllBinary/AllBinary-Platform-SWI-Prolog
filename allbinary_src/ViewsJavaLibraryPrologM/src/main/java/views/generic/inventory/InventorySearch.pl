% Generated Code Do Not Modify

jclass('JcInventorySearch', 'JObject', ['JcInventoryViewSearchInterface'], [f_logUtil = null, f_commonStrings = null, f_basicItemData = null, f_searchRequest = null], [], 'views.generic.inventory', class).

jmethod('JcInventorySearch', s, jclinit, [],
    [nop]).

    
jmethod('JcInventorySearch', s, jnew, [l_searchRequest],
    [ret(alloc('JcInventorySearch', jinit_JcInventorySearch, [l_searchRequest], false))]).

jmethod('JcInventorySearch', i, jinit_JcInventorySearch, [l_searchRequest],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_searchRequest), l_searchRequest)]).

    
jmethod('JcInventorySearch', i, jm_searchSingleStaticPage, [],
    [nop,
        try([
            local(l_storeFront, send(fld(this, f_searchRequest), jm_getStoreFront, [])),
            local(l_searchParams, send(fld(this, f_searchRequest), jm_getParams, [])),
            local(l_columnValueHashMap, send(l_searchParams, jm_get, [])),
            local(l_file, send(new('JcStaticPagesEntity', []), jm_getFile, [send(l_storeFront, jm_getName, []), send(new('JcReplace', ["-", fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_all, [send(l_columnValueHashMap, jm_get, [fld(fld(this, f_basicItemData), f_KEYWORDS)])])])),
            if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_file]), [
                ret(null)], [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, [send(l_storeFront, jm_getCurrentHostName, [])])),
                do(send(l_stringBuffer, jm_append, [send(l_storeFront, jm_getCurrentHostNamePath, [])])),
                do(send(l_stringBuffer, jm_append, [send(l_storeFront, jm_getStaticPath, [])])),
                do(send(l_stringBuffer, jm_append, [l_file])),
                do(send(l_stringBuffer, jm_append, [send(send(fld(this, f_searchRequest), jm_getParams, []), jm_getEndPage, [])])),
                do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)])),
                do(send(l_stringBuffer, jm_append, [fld(scall('JcInputOutputTypeData', jm_getInstance, []), f_DEFAULT)])),
                local(l_filePath, send(new('JcReplace', [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE), "%20"]), jm_all, [send(l_stringBuffer, jm_toString, [])])),
                ret(l_filePath)])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRODUCTSEARCHLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "searchSingleStaticPage", l_e]))], []),
            throw(new('JcException', ["Failed retrieve Single Product Page Static"]))])], none)]).

    
jmethod('JcInventorySearch', i, jm_searchSingleDynamicPage, [],
    [nop,
        try([
            local(l_str, send(this, jm_search, [])),
            ret(idx(l_str, send(send(send(fld(this, f_searchRequest), jm_getParams, []), jm_getStartPageInt, []), jm_intValue, [])))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRODUCTSEARCHLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "searchSingleDynamicPage", l_e]))], []),
            throw(new('JcException', ["Failed retrieve Single Product Page Dynamically"]))])], none)]).

    
jmethod('JcInventorySearch', i, jm_search, [],
    [nop,
        local(l_abeClientInformation, scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        local(l_inventorySearchUtil, scall('JcInventorySearchUtil', jm_getInstance, [])),
        local(l_vector, send(l_inventorySearchUtil, jm_getBasicItemIdColumn, [fld(this, f_searchRequest)])),
        ret(send(l_inventorySearchUtil, jm_search, [l_abeClientInformation, fld(this, f_searchRequest), l_vector]))]).

    
jmethod('JcInventorySearch', i, jm_getProduct, [l_product],
    [nop,
        local(l_abeClientInformation, scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        ret(send(scall('JcInventorySearchProductUtil', jm_getInstance, []), jm_getProduct, [l_abeClientInformation, fld(this, f_searchRequest), l_product]))]).

