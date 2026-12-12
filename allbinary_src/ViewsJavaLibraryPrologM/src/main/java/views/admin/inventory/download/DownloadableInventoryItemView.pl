% Generated Code Do Not Modify

jclass('JcDownloadableInventoryItemView', 'JcHttpStoreComponentView', ['JcRequestMapInterface'], [f_logUtil_DownloadableInventoryItemView = null, f_basicItemData = null, f_request = null, f_id = null, f_itemInterface = null, f_downloadableItem = null, f_requestHashMap = null], ['TYPE_ID' = 0], 'views.admin.inventory.download', class).

jmethod('JcDownloadableInventoryItemView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, [])),
        set(sf('JcDownloadableInventoryItemView', 'TYPE_ID'), 11)]).

    
jmethod('JcDownloadableInventoryItemView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcDownloadableInventoryItemView', jinit_JcDownloadableInventoryItemView, [l_transformInfoInterface], false))]).

jmethod('JcDownloadableInventoryItemView', i, jinit_JcDownloadableInventoryItemView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_DownloadableInventoryItemView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_request), send(send(this, jm_getPageContext, []), jm_getRequest, [])),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcDownloadableInventoryItemView', s, jnew, [l_transformInfoInterface, l_empty],
    [ret(alloc('JcDownloadableInventoryItemView', jinit_JcDownloadableInventoryItemView, [l_transformInfoInterface, l_empty], false))]).

jmethod('JcDownloadableInventoryItemView', i, jinit_JcDownloadableInventoryItemView, [l_transformInfoInterface, l_empty],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_DownloadableInventoryItemView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData), scall('JcBasicItemData', jm_getInstance, [])),
        set(fld(this, f_request), send(send(this, jm_getPageContext, []), jm_getRequest, []))]).

    
jmethod('JcDownloadableInventoryItemView', i, jm_getTypeId, [],
    [nop,
        ret(sf('JcDownloadableInventoryItemView', 'TYPE_ID'))]).

    
jmethod('JcDownloadableInventoryItemView', i, jm_getFormData, [],
    [nop,
        do(send(this, jm_setRequestHashMap, [send(new('JcMultipartRequestParams', [fld(this, f_request)]), jm_toHashMap, [])])),
        set(fld(this, f_id), send(send(this, jm_getRequestHashMap, []), jm_get, [fld(fld(this, f_basicItemData), f_ID)]))]).

    
jmethod('JcDownloadableInventoryItemView', i, jm_addDomNodeInterfaces, [],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        if(ne(fld(this, f_downloadableItem), null), [
            do(send(l_vector, jm_add, [new('JcDownloadableItemView', [fld(this, f_downloadableItem)])]))], []),
        do(send(this, jm_addDomNodeInterface, [new('JcBasicItemView', [fld(this, f_itemInterface), l_vector])]))]).

    
jmethod('JcDownloadableInventoryItemView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_DownloadableInventoryItemView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcDownloadableInventoryItemView', i, jm_processFile, [l_fileItem],
    [nop,
        local(l_fileName, send(l_fileItem, jm_getName, [])),
        local(l_fullPath, send(this, jm_getItemFilePath, [])),
        local(l_itemResourceFile, scall('JcAbFile', jm_createAbFile, [l_fullPath])),
        do(send(l_itemResourceFile, jm_mkdir, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [l_fullPath])),
        do(send(l_stringBuffer, jm_append, [l_fileName])),
        do(send(fld(this, f_logUtil_DownloadableInventoryItemView), jm_putF, [cat(str("FileName: "), str(l_fileName)), this, "processFile()"])),
        local(l_file, scall('JcAbFile', jm_createAbFile, [send(l_stringBuffer, jm_toString, [])])),
        do(send(fld(this, f_logUtil_DownloadableInventoryItemView), jm_putF, [send(l_file, jm_getPath, []), this, "processFiles()"])),
        do(send(l_file, jm_createNewFile, [])),
        local(l_byteArray, send(l_fileItem, jm_get, [])),
        do(send(scall('JcFileUtil', jm_getInstance, []), jm_write, [new('JcByteArrayInputStream', [l_byteArray]), l_file]))]).

    
jmethod('JcDownloadableInventoryItemView', i, jm_unzip, [l_fileItem],
    [nop,
        local(l_fileName, send(l_fileItem, jm_getName, [])),
        local(l_fullPath, send(this, jm_getItemFilePath, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [l_fullPath])),
        do(send(l_stringBuffer, jm_append, [l_fileName])),
        do(send(fld(this, f_logUtil_DownloadableInventoryItemView), jm_putF, [cat(str("FileName: "), str(l_fileName)), this, "unzip()"])),
        local(l_file, scall('JcAbFile', jm_createAbFile, [send(l_stringBuffer, jm_toString, [])])),
        do(send(fld(this, f_logUtil_DownloadableInventoryItemView), jm_putF, [send(l_file, jm_getPath, []), this, "unzip()"])),
        do(send(scall('JcZipFileUtil', jm_getInstance, []), jm_unzip, [l_fullPath, l_file, l_fileName]))]).

    
jmethod('JcDownloadableInventoryItemView', i, jm_getItemFilePath, [],
    [nop,
        local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])])),
        local(l_filePathData, scall('JcFilePathData', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])])),
        do(send(l_stringBuffer, jm_append, [send(l_storeFrontInterface, jm_getCurrentHostNamePath, [])])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_itemInterface), jm_getCategory, [])])),
        do(sendh(l_stringBuffer, jm_appendchar, [fld(l_filePathData, f_SEPARATORCHAR)], ['C'])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_itemInterface), jm_getId, [])])),
        do(sendh(l_stringBuffer, jm_appendchar, [fld(l_filePathData, f_SEPARATORCHAR)], ['C'])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_downloadableItem), jm_getId, [])])),
        do(sendh(l_stringBuffer, jm_appendchar, [fld(l_filePathData, f_SEPARATORCHAR)], ['C'])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcDownloadableInventoryItemView', i, jm_setRequestHashMap, [l_requestHashMap],
    [nop,
        set(fld(this, f_requestHashMap), l_requestHashMap)]).

    
jmethod('JcDownloadableInventoryItemView', i, jm_getRequestHashMap, [],
    [nop,
        ret(fld(this, f_requestHashMap))]).

    
jmethod('JcDownloadableInventoryItemView', i, jm_getDownloadableItem, [],
    [nop,
        ret(fld(this, f_downloadableItem))]).

