% Generated Code Do Not Modify

jclass('JcInventoryItemView', 'JcHttpStoreComponentView', ['JcRequestMapInterface'], [f_logUtil_InventoryItemView = null, f_basicItemData = null, f_request = null, f_imageFileName = null, f_mediaData = null, f_itemInterface = null, f_downloadableItemVector = null, f_requestHashMap = null], ['TYPE_ID' = 0], 'views.admin.inventory', class).

jmethod('JcInventoryItemView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, [])),
        set(sf('JcInventoryItemView', 'TYPE_ID'), 10)]).

    
jmethod('JcInventoryItemView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcInventoryItemView', jinit_JcInventoryItemView, [l_transformInfoInterface], false))]).

jmethod('JcInventoryItemView', i, jinit_JcInventoryItemView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_InventoryItemView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_request), send(send(this, jm_getPageContext, []), jm_getRequest, [])),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcInventoryItemView', s, jnew, [l_transformInfoInterface, l_empty],
    [ret(alloc('JcInventoryItemView', jinit_JcInventoryItemView, [l_transformInfoInterface, l_empty], false))]).

jmethod('JcInventoryItemView', i, jinit_JcInventoryItemView, [l_transformInfoInterface, l_empty],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_InventoryItemView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_request), send(send(this, jm_getPageContext, []), jm_getRequest, []))]).

    
jmethod('JcInventoryItemView', i, jm_getTypeId, [],
    [nop,
        ret(sf('JcInventoryItemView', 'TYPE_ID'))]).

    
jmethod('JcInventoryItemView', i, jm_getFormData, [],
    [nop,
        do(send(this, jm_setRequestHashMap, [send(new('JcMultipartRequestParams', [fld(this, f_request)]), jm_toHashMap, [])])),
        local(l_imageFileItemObject, send(send(this, jm_getRequestHashMap, []), jm_get, [fld(fld(this, f_basicItemData), f_IMAGE)])),
        if(send(scall('JcHttpFileUploadUtil', jm_getInstance, []), jm_isValid, [l_imageFileItemObject]), [
            local(l_fileItem, l_imageFileItemObject),
            if(and(ne(l_fileItem, null), cmp(gt, send(l_fileItem, jm_getSize, []), 1)), [
                set(fld(this, f_imageFileName), send(scall('JcHttpRequestUtil', jm_getInstance, []), jm_generateFileName, [send(l_fileItem, jm_getName, [])])),
                local(l_pathData, scall('JcAbPathData', jm_getInstance, [])),
                local(l_pathUtil, scall('JcPathUtil', jm_getInstance, [])),
                set(fld(this, f_mediaData), scall('JcMediaData', jm_get, [send(l_pathData, jm_getExtension, [fld(this, f_imageFileName)])])),
                set(fld(this, f_imageFileName), send(l_pathUtil, jm_getWithoutExtension, [fld(this, f_imageFileName)])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, ["Uploaded File Data: "])),
                    do(send(l_stringBuffer, jm_append, [fld(this, f_imageFileName)])),
                    do(send(l_stringBuffer, jm_append, [" Extension: "])),
                    do(send(l_stringBuffer, jm_append, [send(fld(this, f_mediaData), jm_getName, [])])),
                    do(send(fld(this, f_logUtil_InventoryItemView), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "getFormData()"]))], [])], [])], []),
        set(fld(this, f_itemInterface), new('JcBasicItem', [send(this, jm_getRequestHashMap, [])]))]).

    
jmethod('JcInventoryItemView', i, jm_addDomNodeInterfaces, [],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        local(l_downloadableItem, null),
        local(l_size, send(fld(this, f_downloadableItemVector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_downloadableItem, send(fld(this, f_downloadableItemVector), jm_get, [l_index])),
            do(send(l_vector, jm_add, [new('JcDownloadableItemView', [l_downloadableItem])]))]),
        do(send(this, jm_addDomNodeInterface, [new('JcBasicItemView', [fld(this, f_itemInterface), l_vector])]))]).

    
jmethod('JcInventoryItemView', i, jm_getItemInterface, [],
    [nop,
        ret(fld(this, f_itemInterface))]).

    
jmethod('JcInventoryItemView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_InventoryItemView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcInventoryItemView', i, jm_processImageFiles, [],
    [nop,
        local(l_set, send(send(this, jm_getRequestHashMap, []), jm_keySet, [])),
        local(l_fieldNameArray, send(l_set, jm_toArray, [])),
        local(l_size, alen(l_fieldNameArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_fieldName, idx(l_fieldNameArray, l_index)),
            if(eq(send(l_fieldName, jm_compareTo, [fld(fld(this, f_basicItemData), f_IMAGE)]), 0), [
                local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])])),
                local(l_inventoryUploadMediaUtil, new('JcInventoryUploadMediaUtil', [l_storeFrontInterface, fld(this, f_itemInterface)])),
                local(l_fileItem, send(send(this, jm_getRequestHashMap, []), jm_get, [fld(fld(this, f_basicItemData), f_IMAGE)])),
                set(fld(this, f_itemInterface), send(l_inventoryUploadMediaUtil, jm_saveFiles, [send(l_fileItem, jm_get, []), fld(this, f_imageFileName), fld(this, f_mediaData)]))], [])])]).

    
jmethod('JcInventoryItemView', i, jm_setRequestHashMap, [l_requestHashMap],
    [nop,
        set(fld(this, f_requestHashMap), l_requestHashMap)]).

    
jmethod('JcInventoryItemView', i, jm_getRequestHashMap, [],
    [nop,
        ret(fld(this, f_requestHashMap))]).

