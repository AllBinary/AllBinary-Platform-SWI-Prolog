% Generated Code Do Not Modify

jclass('JcProductListing', 'JObject', ['JcProductListingInterface'], [f_logUtil = null, f_directory = null, f_basicItemData = null, f_storeFronts = null, f_staticPages = null, f_inventory = null, f_searchRequest = null, f_INVENTORY = null], [], 'views.admin.inventory.listings', class).

jmethod('JcProductListing', s, jclinit, [],
    [nop]).

    
jmethod('JcProductListing', s, jnew, [l_searchRequest],
    [ret(alloc('JcProductListing', jinit_JcProductListing, [l_searchRequest], false))]).

jmethod('JcProductListing', i, jinit_JcProductListing, [l_searchRequest],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_directory), scall('JcDirectory', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_INVENTORY), ".InventoryView"),
        set(fld(this, f_searchRequest), l_searchRequest),
        set(fld(this, f_storeFronts), new('JcStoreFrontsEntity', [])),
        set(fld(this, f_staticPages), new('JcStaticPagesEntity', [])),
        set(fld(this, f_inventory), new('JcInventoryEntity', []))]).

    
jmethod('JcProductListing', i, jm_getHashSet, [l_storeFront],
    [nop,
        local(l_inventoryColumnUtil, scall('JcInventoryColumnUtil', jm_getInstance, [])),
        local(l_keywords, send(l_inventoryColumnUtil, jm_getColumnWhereLike, [fld(this, f_inventory), send(l_storeFront, jm_getCategoryPath, []), fld(fld(this, f_basicItemData), f_KEYWORDS)])),
        local(l_subStoreVector, send(l_storeFront, jm_getSubStores, [])),
        local(l_size, send(l_subStoreVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_subStore, send(l_subStoreVector, jm_get, [l_index])),
            local(l_substoreKeywords, send(l_inventoryColumnUtil, jm_getColumnWhereLike, [fld(this, f_inventory), cat(str(fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)), str(l_subStore)), fld(fld(this, f_basicItemData), f_CATEGORY)])),
            do(send(l_keywords, jm_addAllList, [l_substoreKeywords]))]),
        local(l_uniqueTokens, new('JcUniqueTokens', [])),
        local(l_keywordHashSet, send(l_uniqueTokens, jm_getWhithoutDashesAndSkipNumberOnlyTokens, [l_keywords])),
        ret(l_keywordHashSet)]).

    
jmethod('JcProductListing', i, jm_savePage, [l_file, l_data],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_STATICPAGEGENERATIONLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Creating File: "), str(l_file)), this, "generateAll()"]))], []),
        local(l_newFile, scall('JcAbFile', jm_createAbFile, [l_file])),
        if(send(l_newFile, jm_exists, []), [
            do(send(l_newFile, jm_delete, []))], []),
        do(send(l_newFile, jm_createNewFile, [])),
        if(send(l_newFile, jm_exists, []), [
            local(l_idOutData, send(scall('JcDataOutputStreamFactory', jm_getInstance, []), jm_getInstanceForAbFile, [l_newFile])),
            do(send(l_idOutData, jm_writeBytes, [l_data])),
            do(send(l_idOutData, jm_flush, [])),
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_idOutData])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_STATICPAGEGENERATIONLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Wrote Total Bytes: "), str(send(l_newFile, jm_length, []))), this, "generateAll()"]))], [])], [
            throw(new('JcException', [cat(str("Could Not Create: "), str(l_file))]))])]).

    
jmethod('JcProductListing', i, jm_create, [l_keywordData, l_keywordFilenameHashMap, l_vector, l_staticPath],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_hashMap, scall('JcSpecialCharacterUtil', jm_getHashMap, [])),
        do(send(l_hashMap, jm_put, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        local(l_pageName, send(new('JcReplace', [l_hashMap]), jm_all, [l_keywordData])),
        local(l_searchParams, send(fld(this, f_searchRequest), jm_getParams, [])),
        do(send(l_searchParams, jm_add, [fld(fld(this, f_basicItemData), f_KEYWORDS), l_keywordData])),
        do(send(l_searchParams, jm_setStartPage, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        do(send(fld(this, f_searchRequest), jm_setParams, [l_searchParams])),
        do(send(fld(this, f_searchRequest), jm_setFileBaseName, [l_pageName])),
        local(l_abeClientInformation, scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        local(l_inventorySearchUtil, scall('JcInventorySearchUtil', jm_getInstance, [])),
        local(l_productListingPages, send(l_inventorySearchUtil, jm_search, [l_abeClientInformation, fld(this, f_searchRequest), l_vector])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_productListingPages)), [do(pre(l_index, i, 1))], [
            if(eq(idx(l_productListingPages, l_index), null), [
                break], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_STATICPAGEGENERATIONLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Saving Listing: "), str(l_index)), this, "generateAll()"]))], []),
            local(l_indexStr, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
            if(cmp(gt, l_index, 0), [
                set(l_indexStr, send(l_index, jm_toString, []))], []),
            do(send(l_keywordFilenameHashMap, jm_put, [l_keywordData, cat(str(l_pageName), str(l_indexStr))])),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, [send(l_staticPath, jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [l_pageName])),
            do(send(l_stringBuffer, jm_append, [l_indexStr])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcInputOutputTypeData', jm_getInstance, []), f_DEFAULT)])),
            local(l_file, send(l_stringBuffer, jm_toString, [])),
            if(not(send(fld(this, f_directory), jm_create, [l_staticPath])), [
                throw(new('JcException', [cat(str("Could Not Create Directory: "), str(l_staticPath))]))], []),
            do(send(this, jm_savePage, [l_file, idx(l_productListingPages, l_index)]))])]).

    
jmethod('JcProductListing', i, jm_addStaticPageInfoToDatabase, [l_storeFront, l_keywordFilenameHashMap],
    [nop,
        local(l_keywordHashSet, send(l_keywordFilenameHashMap, jm_keySet, [])),
        local(l_keywordArray, send(l_keywordHashSet, jm_toArray, [])),
        local(l_size, alen(l_keywordArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_insertVector, new('JcBasicArrayListD', [])),
            local(l_keywordData, idx(l_keywordArray, l_index)),
            local(l_fileName, send(l_keywordFilenameHashMap, jm_get, [l_keywordData])),
            do(send(l_insertVector, jm_add, [send(l_storeFront, jm_getName, [])])),
            do(send(l_insertVector, jm_add, [l_keywordData])),
            do(send(l_insertVector, jm_add, [l_fileName])),
            do(send(fld(this, f_staticPages), jm_insert, [l_insertVector]))])]).

    
jmethod('JcProductListing', i, jm_generateAll, [],
    [nop,
        try([
            local(l_storeFront, send(fld(this, f_searchRequest), jm_getStoreFront, [])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])])),
            do(send(l_stringBuffer, jm_append, [send(l_storeFront, jm_getName, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
            do(send(l_stringBuffer, jm_append, [send(l_storeFront, jm_getStaticPath, [])])),
            local(l_staticPath, new('JcAbPath', [send(l_stringBuffer, jm_toString, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_STATICPAGEGENERATIONLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Store Static Pages Path: "), str(l_staticPath)), this, "generateAll()"]))], []),
            local(l_keywordHashSet, send(this, jm_getHashSet, [l_storeFront])),
            local(l_keywordArray, send(l_keywordHashSet, jm_toArray, [])),
            local(l_size, alen(l_keywordArray)),
            local(l_keywordFilenameHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            if(eq(l_size, 0), [
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, ["Products For "])),
                do(send(l_stringBuffer, jm_append, [send(l_storeFront, jm_getName, [])])),
                do(send(l_stringBuffer, jm_append, [" Store Not Found"])),
                ret(send(l_stringBuffer, jm_toString, []))], []),
            local(l_inventorySearchUtil, scall('JcInventorySearchUtil', jm_getInstance, [])),
            local(l_vector, send(l_inventorySearchUtil, jm_getBasicItemIdColumn, [fld(this, f_searchRequest)])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_keywordData, idx(l_keywordArray, l_index)),
                if(cmp(gt, send(l_keywordData, jm_length, []), 1), [
                    do(send(this, jm_create, [l_keywordData, l_keywordFilenameHashMap, l_vector, l_staticPath]))], [])]),
            do(send(this, jm_addStaticPageInfoToDatabase, [l_storeFront, l_keywordFilenameHashMap])),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, ["Static Files Generated Successfully For "])),
            do(send(l_stringBuffer, jm_append, [send(l_storeFront, jm_getName, [])])),
            do(send(l_stringBuffer, jm_append, [" it used packages "])),
            do(send(l_stringBuffer, jm_append, [send(l_storeFront, jm_getPackageLocation, [])])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_INVENTORY)])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcProductListing', i, jm_generateAll, [l_storeName],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(ne(l_storeName, null), [
                if(ne(send(l_storeName, jm_compareTo, [sf('JcGLOBALS2', 'GENERATEALLSTORES')]), 0), [
                    do(send(fld(this, f_searchRequest), jm_setStoreFront, [send(fld(this, f_storeFronts), jm_getStoreFrontInterface, [l_storeName])])),
                    do(send(l_stringBuffer, jm_append, [send(this, jm_generateAll, [])])),
                    do(send(l_stringBuffer, jm_append, ["<br />"]))], [
                    local(l_storeFrontVector, send(fld(this, f_storeFronts), jm_getStoreFrontNames, [])),
                    local(l_size, send(l_storeFrontVector, jm_size, [])),
                    for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                        set(l_storeName, send(l_storeFrontVector, jm_get, [l_index])),
                        do(send(fld(this, f_searchRequest), jm_setStoreFront, [send(fld(this, f_storeFronts), jm_getStoreFrontInterface, [l_storeName])])),
                        do(send(l_stringBuffer, jm_append, [send(this, jm_generateAll, [])])),
                        do(send(l_stringBuffer, jm_append, ["<br />"]))])])], [
                ret("Generation Failed No Store Specified<br/>")]),
            do(send(l_stringBuffer, jm_append, ["All Static Pages Generated<br/>"])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

