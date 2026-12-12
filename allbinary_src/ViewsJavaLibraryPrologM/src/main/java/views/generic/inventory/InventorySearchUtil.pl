% Generated Code Do Not Modify

jclass('JcInventorySearchUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_commonPhoneStrings = null, f_basicItemData = null], ['instance' = null], 'views.generic.inventory', class).

jmethod('JcInventorySearchUtil', s, jclinit, [],
    [nop,
        set(sf('JcInventorySearchUtil', 'instance'), new('JcInventorySearchUtil', []))]).

jmethod('JcInventorySearchUtil', s, jnew, [],
    [ret(alloc('JcInventorySearchUtil', jinit_JcInventorySearchUtil, [], false))]).

jmethod('JcInventorySearchUtil', i, jinit_JcInventorySearchUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_commonPhoneStrings), scall('JcCommonPhoneStrings', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, []))]).

    
jmethod('JcInventorySearchUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInventorySearchUtil', 'instance'))]).

    
jmethod('JcInventorySearchUtil', i, jm_getBasicItemIdColumn, [l_searchRequest],
    [nop,
        local(l_inventoryEntityInterface, send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, [])),
        local(l_storeFrontInterface, send(l_searchRequest, jm_getStoreFront, [])),
        local(l_inventorySearchUtil, scall('JcInventoryColumnUtil', jm_getInstance, [])),
        local(l_column, send(l_inventorySearchUtil, jm_getColumnWhereLike, [l_inventoryEntityInterface, send(l_storeFrontInterface, jm_getCategoryPath, []), fld(fld(this, f_basicItemData), f_ID)])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRODUCTSEARCHLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Number Of Items Found: "), str(send(l_column, jm_size, []))), this, "search"]))], []),
        local(l_subStoreVector, send(l_storeFrontInterface, jm_getSubStores, [])),
        local(l_size, send(l_subStoreVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_subStore, send(l_subStoreVector, jm_get, [l_index])),
            local(l_substoreIdColumn, send(l_inventorySearchUtil, jm_getColumnWhereLike, [l_inventoryEntityInterface, l_subStore, fld(fld(this, f_basicItemData), f_ID)])),
            do(send(l_column, jm_addAllList, [l_substoreIdColumn]))]),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRODUCTSEARCHLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Number Of Items Found Including SubStores: "), str(send(l_column, jm_size, []))), this, "search"]))], []),
        ret(l_column)]).

    
jmethod('JcInventorySearchUtil', i, jm_getNoResults, [l_viewDocumentInterface, l_inventoryNode],
    [nop,
        do(send(l_inventoryNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [send(l_viewDocumentInterface, jm_getDoc, []), sf('JcSearchData', 'TOTAL_NUMBER_PAGES'), fld(fld(this, f_commonPhoneStrings), f_ZERO)])])),
        do(send(l_inventoryNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [send(l_viewDocumentInterface, jm_getDoc, []), sf('JcSearchData', 'TOTAL_NUMBER_ITEMS'), fld(fld(this, f_commonPhoneStrings), f_ZERO)])])),
        local(l_success, scall('JcXmlDocumentHelper', jm_toString, [send(l_viewDocumentInterface, jm_getDoc, [])])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRODUCTSEARCHLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("No Results Xml: "), str(l_success)), this, "search"]))], []),
        ret(l_success)]).

    
jmethod('JcInventorySearchUtil', i, jm_search, [l_abeClientInformation, l_searchRequest, l_column],
    [nop,
        try([
            local(l_inventoryEntityInterface, send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, [])),
            local(l_searchParams, send(l_searchRequest, jm_getParams, [])),
            local(l_startPage, send(send(l_searchParams, jm_getStartPageInt, []), jm_intValue, [])),
            local(l_endPage, send(send(l_searchParams, jm_getEndPageInt, []), jm_intValue, [])),
            local(l_pageLength, send(send(l_searchParams, jm_getLengthInt, []), jm_intValue, [])),
            local(l_savedPagesInRange, 0),
            local(l_columnValueHashMap, send(l_searchParams, jm_get, [])),
            local(l_keyword, send(new('JcReplace', ["-", fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_all, [send(l_columnValueHashMap, jm_get, [fld(fld(this, f_basicItemData), f_KEYWORDS)])])),
            if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_keyword]), [
                ret(null)], []),
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(cmp(ge, l_startPage, 0), [
                if(eq(l_pageLength, 0), [
                    set(l_pageLength, sf('JcSearchData', 'DEFAULT_PAGE_LENGTH'))], []),
                local(l_MAXPAGES, 100),
                local(l_productListingPages, newarr([l_MAXPAGES], null)),
                local(l_documents, newarr([l_MAXPAGES], null)),
                local(l_inventoryNodes, newarr([l_MAXPAGES], null)),
                set(l_keyword, send(l_keyword, jm_toUpperCase, [])),
                local(l_lastPage, neg(i, 1)),
                local(l_numberOfResultsOnCurrentPage, 0),
                local(l_numberOfResults, 0),
                local(l_viewDocumentInterface, scall('JcTransformStoreDocumentFactory', jm_getInstance, [l_searchRequest])),
                local(l_inventoryNode, send(send(l_viewDocumentInterface, jm_getDoc, []), jm_createElement, [sf('JcInventoryData', 'INVENTORY')])),
                do(send(send(l_viewDocumentInterface, jm_getBaseNode, []), jm_appendChild, [l_inventoryNode])),
                do(send(l_inventoryNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [send(l_viewDocumentInterface, jm_getDoc, []), sf('JcSearchData', 'PAGE'), send(l_startPage, jm_toString, [])])])),
                if(ne(send(l_searchRequest, jm_getFileBaseName, []), null), [
                    do(send(l_inventoryNode, jm_appendChild, [send(l_searchRequest, jm_getFileBaseNameNode, [send(l_viewDocumentInterface, jm_getDoc, [])])]))], []),
                local(l_currentPage, neg(i, 1)),
                local(l_size, send(l_column, jm_size, [])),
                for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                    local(l_product, rt(newString, [send(l_column, jm_get, [l_index])])),
                    local(l_itemInterface, send(l_inventoryEntityInterface, jm_getItem, [l_product])),
                    local(l_keywords, send(l_itemInterface, jm_getKeywords, [])),
                    set(l_keywords, send(l_keywords, jm_toUpperCase, [])),
                    if(ne(send(l_keywords, jm_indexOf, [l_keyword]), neg(i, 1)), [
                        if(and(cmp(ge, bin(i, add, l_currentPage, 1), l_startPage), cmp(le, bin(i, add, l_currentPage, 1), l_endPage)), [
                            local(l_itemNode, send(new('JcBasicItemView', [l_itemInterface, new('JcBasicArrayListD', [])]), jm_toXmlNode, [send(l_viewDocumentInterface, jm_getDoc, [])])),
                            do(send(l_itemNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [send(l_viewDocumentInterface, jm_getDoc, []), sf('JcBasketData', 'ITEMTOTALINBASKET'), fld(fld(this, f_commonPhoneStrings), f_ONE)])])),
                            do(send(l_inventoryNode, jm_appendChild, [send(l_itemNode, jm_cloneNode, [true])]))], []),
                        set(l_currentPage, bin(i, sub, bin(i, div, bin(i, add, l_numberOfResults, 1), l_pageLength), 1)),
                        do(pre(l_numberOfResultsOnCurrentPage, i, 1)),
                        if(cmp(lt, l_lastPage, l_currentPage), [
                            if(and(cmp(ge, l_currentPage, l_startPage), cmp(le, l_currentPage, l_endPage)), [
                                do(send(l_inventoryNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [send(l_viewDocumentInterface, jm_getDoc, []), sf('JcSearchData', 'TOTAL_NUMBER_ITEMS_ON_THIS_PAGE'), send(l_numberOfResultsOnCurrentPage, jm_toString, [])])])),
                                set(idx(l_documents, l_currentPage), send(l_viewDocumentInterface, jm_getDoc, [])),
                                set(idx(l_inventoryNodes, l_currentPage), l_inventoryNode),
                                do(pre(l_savedPagesInRange, i, 1)),
                                set(l_viewDocumentInterface, scall('JcTransformStoreDocumentFactory', jm_getInstance, [l_searchRequest])),
                                set(l_inventoryNode, send(send(l_viewDocumentInterface, jm_getDoc, []), jm_createElement, [sf('JcInventoryData', 'INVENTORY')])),
                                do(send(send(l_viewDocumentInterface, jm_getBaseNode, []), jm_appendChild, [l_inventoryNode])),
                                do(send(l_inventoryNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [send(l_viewDocumentInterface, jm_getDoc, []), sf('JcSearchData', 'PAGE'), send(bin(i, add, l_currentPage, 1), jm_toString, [])])])),
                                if(ne(send(l_searchRequest, jm_getFileBaseName, []), null), [
                                    do(send(l_inventoryNode, jm_appendChild, [send(l_searchRequest, jm_getFileBaseNameNode, [send(l_viewDocumentInterface, jm_getDoc, [])])]))], [])], []),
                            set(l_lastPage, l_currentPage),
                            set(l_numberOfResultsOnCurrentPage, 0)], []),
                        do(pre(l_numberOfResults, i, 1)),
                        if(cmp(ge, l_lastPage, bin(i, sub, l_MAXPAGES, 1)), [
                            break], [])], [])]),
                if(and(cmp(gt, l_numberOfResultsOnCurrentPage, 0), and(cmp(ge, bin(i, add, l_currentPage, 1), l_startPage), cmp(le, bin(i, add, l_currentPage, 1), l_endPage))), [
                    do(send(l_inventoryNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [send(l_viewDocumentInterface, jm_getDoc, []), sf('JcSearchData', 'TOTAL_NUMBER_ITEMS_ON_THIS_PAGE'), send(bin(i, sub, l_numberOfResultsOnCurrentPage, 1), jm_toString, [])])])),
                    set(idx(l_documents, bin(i, add, l_lastPage, 1)), send(l_viewDocumentInterface, jm_getDoc, [])),
                    set(idx(l_inventoryNodes, bin(i, add, l_lastPage, 1)), l_inventoryNode),
                    do(pre(l_savedPagesInRange, i, 1))], []),
                if(cmp(gt, l_numberOfResultsOnCurrentPage, 0), [
                    do(pre(l_lastPage, i, 1))], []),
                if(cmp(gt, l_endPage, bin(i, sub, l_MAXPAGES, 1)), [
                    set(l_endPage, bin(i, sub, l_MAXPAGES, 1))], []),
                for([local(l_index, l_startPage)], cmp(le, l_index, l_endPage), [do(pre(l_index, i, 1))], [
                    if(cmp(le, l_index, l_lastPage), [
                        local(l_tempDocument, idx(l_documents, l_index)),
                        do(send(idx(l_inventoryNodes, l_index), jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_tempDocument, sf('JcSearchData', 'TOTAL_NUMBER_PAGES'), send(bin(i, add, l_lastPage, 1), jm_toString, [])])])),
                        do(send(idx(l_inventoryNodes, l_index), jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_tempDocument, sf('JcSearchData', 'TOTAL_NUMBER_ITEMS'), send(l_numberOfResults, jm_toString, [])])])),
                        for([local(l_pageIndex, 0)], cmp(le, l_pageIndex, l_lastPage), [do(pre(l_pageIndex, i, 1))], [
                            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                            do(send(l_stringBuffer, jm_append, [send(l_searchRequest, jm_getFileBaseName, [])])),
                            if(cmp(gt, send(l_stringBuffer, jm_length, []), 0), [
                                if(ne(l_pageIndex, 0), [
                                    do(send(l_stringBuffer, jm_append, [str(l_pageIndex)]))], []),
                                do(send(idx(l_inventoryNodes, l_index), jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_tempDocument, sf('JcSearchData', 'PAGE_INFO'), str(l_pageIndex), send(l_stringBuffer, jm_toString, [])])]))], [
                                do(send(idx(l_inventoryNodes, l_index), jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_tempDocument, sf('JcSearchData', 'PAGE_INFO'), str(l_pageIndex), sf('JcSearchData', 'SEARCH')])]))])]),
                        local(l_success, scall('JcXmlDocumentHelper', jm_toString, [l_tempDocument])),
                        set(idx(l_productListingPages, l_index), send(new('JcStoreTransformer', [l_abeClientInformation, new('JcTransformInfoHttpSearch', [l_searchRequest])]), jm_translate, [l_success]))], [])]),
                if(eq(l_savedPagesInRange, 0), [
                    local(l_result, send(this, jm_getNoResults, [l_viewDocumentInterface, l_inventoryNode])),
                    set(idx(l_productListingPages, 0), send(new('JcStoreTransformer', [l_abeClientInformation, new('JcTransformInfoHttpSearch', [l_searchRequest])]), jm_translate, [l_result]))], []),
                ret(l_productListingPages)], [
                ret(null)])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRODUCTSEARCHLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "search", l_e]))], []),
            ret(null)])], none)]).

