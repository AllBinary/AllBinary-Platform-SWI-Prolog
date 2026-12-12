% Generated Code Do Not Modify

jclass('JcCategoryRequestHelper', 'JcModifyTable', [], [f_logUtil = null, f_pageContext = null, f_hashMap = null, f_request = null, f_categoryLoaderInterface = null, f_categoryInterface = null, f_childCategoryInterface = null, f_transformInfoInterface = null], ['categoryRequest' = null], 'admin.taghelpers', class).

jmethod('JcCategoryRequestHelper', s, jclinit, [],
    [nop,
        do(scall('JcModifyTable', jclinit, [])),
        set(sf('JcCategoryRequestHelper', 'categoryRequest'), send(send(send(send(new('JcStringMaker', []), jm_append, ["<"]), jm_append, [fld(scall('JcCategoryData', jm_getInstance, []), f_REQUEST)]), jm_append, [">"]), jm_toString, []))]).

    
jmethod('JcCategoryRequestHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcCategoryRequestHelper', jinit_JcCategoryRequestHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcCategoryRequestHelper', i, jinit_JcCategoryRequestHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcModifyTable', jinit_JcModifyTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        try([
            set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
            set(fld(this, f_pageContext), l_pageContext),
            set(fld(this, f_hashMap), l_hashMap),
            do(send(this, jm_getXmlData, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "CategoryRequestHelper()", l_e]))], [])])], none)]).

    
jmethod('JcCategoryRequestHelper', i, jm_getXmlData, [],
    [nop,
        try([
            local(l_map, send(fld(this, f_request), jm_getParameterMap, [])),
            local(l_categoryData, scall('JcCategoryData', jm_getInstance, [])),
            local(l_keys, send(l_map, jm_keySet, [])),
            local(l_keyArray, send(l_keys, jm_toArray, [])),
            local(l_size, alen(l_keyArray)),
            if(cmp(gt, l_size, 0), [
                local(l_xmlRequest, idx(l_keyArray, 0)),
                local(l_index, 1),
                while(and(cmp(lt, l_index, l_size), not(send(l_xmlRequest, jm_startsWith, [sf('JcCategoryRequestHelper', 'categoryRequest')]))), [
                    set(l_xmlRequest, idx(l_keyArray, l_index)),
                    if(send(l_xmlRequest, jm_startsWith, [sf('JcCategoryRequestHelper', 'categoryRequest')]), [
                        break], [])]),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [l_xmlRequest, this, "getXmlData()"]))], []),
                local(l_document, scall('JcDomDocumentHelper', jm_create, [l_xmlRequest])),
                local(l_requestNode, scall('JcDomSearchHelper', jm_getNode, [fld(l_categoryData, f_REQUEST), send(l_document, jm_getChildNodes, [])])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [scall('JcXmlDocumentHelper', jm_toString, [l_document]), this, "getXmlData()"]))], []),
                do(send(this, jm_setCategoryLoader, [l_requestNode])),
                local(l_parentCategoryNode, scall('JcDomSearchHelper', jm_getNode, [fld(l_categoryData, f_PARENT), send(l_requestNode, jm_getChildNodes, [])])),
                local(l_categoryNode, scall('JcDomSearchHelper', jm_getNode, [fld(l_categoryData, f_NAME), send(l_parentCategoryNode, jm_getChildNodes, [])])),
                set(fld(this, f_categoryInterface), send(new('JcStoreCategoryFactory', [fld(this, f_transformInfoInterface)]), jm_getRootInstanceFromNode, [l_categoryNode])),
                set(fld(this, f_categoryInterface), send(fld(this, f_categoryLoaderInterface), jm_get, [fld(this, f_categoryInterface)])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                    do(send(fld(this, f_categoryInterface), jm_log, [])),
                    do(send(fld(this, f_logUtil), jm_putF, ["Loaded Parent Category", this, "getXmlData()"]))], []),
                local(l_childCategoryNode, scall('JcDomSearchHelper', jm_getNodeNoThrow, [fld(l_categoryData, f_NAME), send(l_requestNode, jm_getChildNodes, [])])),
                if(ne(l_childCategoryNode, null), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                        do(send(fld(this, f_logUtil), jm_putF, ["Loading Child Category", this, "getXmlData()"]))], []),
                    set(fld(this, f_childCategoryInterface), send(new('JcStoreCategoryFactory', [fld(this, f_transformInfoInterface)]), jm_getInstance, [l_childCategoryNode])),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                        do(send(fld(this, f_childCategoryInterface), jm_log, [])),
                        do(send(fld(this, f_logUtil), jm_putF, ["Loaded Child Category", this, "getXmlData()"]))], [])], [
                    set(fld(this, f_childCategoryInterface), fld(this, f_categoryInterface))])], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getXmlData()", l_e]))], [])])], none)]).

    
jmethod('JcCategoryRequestHelper', i, jm_setCategoryLoader, [l_requestNode],
    [nop,
        local(l_storeNameNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), send(l_requestNode, jm_getChildNodes, [])])),
        if(ne(l_storeNameNode, null), [
            local(l_storeName, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_storeNameNode])),
            if(ne(l_storeName, null), [
                local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [l_storeName])),
                set(fld(this, f_transformInfoInterface), new('JcTransformInfoBasic', [l_storeFrontInterface, fld(this, f_hashMap), fld(this, f_pageContext)])),
                if(eq(fld(this, f_transformInfoInterface), null), [
                    throw(new('JcException', ["TransformInfo null"]))], []),
                local(l_storeCategoryFactory, new('JcStoreCategoryFactory', [fld(this, f_transformInfoInterface)])),
                set(fld(this, f_categoryLoaderInterface), scall('JcCategoryLoaderFactory', jm_getInstance, [l_storeCategoryFactory]))], [
                throw(new('JcException', [cat(str("Store Name Error: "), str(l_storeName))]))])], [])]).

    
jmethod('JcCategoryRequestHelper', i, jm_insert, [],
    [nop,
        try([
            local(l_success, "Successfully Added the following to the Category table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["inserting", this, "insert()"]))], []),
            do(send(fld(this, f_categoryLoaderInterface), jm_insert, [fld(this, f_categoryInterface), fld(this, f_childCategoryInterface)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "insert()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to add item to Category"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "insert()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcCategoryRequestHelper', i, jm_delete, [],
    [nop,
        try([
            local(l_success, cat(str(cat(str(cat(str("Successfully Removed "), str(fld(scall('JcCategoryData', jm_getInstance, []), f_NAME)))), str("="))), str(send(fld(this, f_childCategoryInterface), jm_getPath, [])))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Deleting", this, "delete()"]))], []),
            do(send(fld(this, f_categoryLoaderInterface), jm_delete, [fld(this, f_categoryInterface), fld(this, f_childCategoryInterface)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "delete()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            try([
                local(l_error, cat(str("Failed to remove category: "), str(send(fld(this, f_childCategoryInterface), jm_getPath, [])))),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                    do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "delete()", l_e]))], []),
                ret(l_error)], [c(['JcException'], l_e2, [
                local(l_error, "Failed to remove category and show the path of the failed category"),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                    do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "delete()", l_e2]))], []),
                ret(l_error)])], none)])], none)]).

    
jmethod('JcCategoryRequestHelper', i, jm_viewCategory, [],
    [nop,
        try([
            local(l_document, send(new('JcCategoryComponent', [fld(this, f_childCategoryInterface)]), jm_toXmlDoc, [])),
            local(l_xmlString, scall('JcXmlDocumentHelper', jm_toString, [l_document])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_xmlString, this, "viewCategory()"]))], []),
            ret(l_xmlString)], [c(['JcException'], l_e, [
            local(l_error, "Failed to get Category"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "viewCategory()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcCategoryRequestHelper', i, jm_viewCategories, [],
    [nop,
        try([
            local(l_success, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "viewCategories()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to view Categories table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "viewCategories()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcCategoryRequestHelper', i, jm_update, [],
    [nop,
        try([
            local(l_success, "New Item Successfully added"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "update()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to add Item"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(l_error)])], none)]).

