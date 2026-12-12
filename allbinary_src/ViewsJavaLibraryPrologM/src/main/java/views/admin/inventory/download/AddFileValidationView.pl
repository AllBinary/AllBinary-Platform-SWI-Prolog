% Generated Code Do Not Modify

jclass('JcAddFileValidationView', 'JcDownloadableInventoryItemView', ['JcValidationComponentInterface'], [f_logUtil_AddFileValidationView = null, f_basicItemData_AddFileValidationView = null], ['ADDPRODUCT' = null, 'ADDANOTHERDOWNLOADABLE' = null], 'views.admin.inventory.download', class).

jmethod('JcAddFileValidationView', s, jclinit, [],
    [nop,
        do(scall('JcDownloadableInventoryItemView', jclinit, [])),
        set(sf('JcAddFileValidationView', 'ADDPRODUCT'), "Finish"),
        set(sf('JcAddFileValidationView', 'ADDANOTHERDOWNLOADABLE'), "Add Another")]).

    
jmethod('JcAddFileValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcAddFileValidationView', jinit_JcAddFileValidationView, [l_transformInfoInterface], false))]).

jmethod('JcAddFileValidationView', i, jinit_JcAddFileValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcDownloadableInventoryItemView', jinit_JcDownloadableInventoryItemView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_AddFileValidationView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData_AddFileValidationView), scall('JcBasicItemData', jm_getInstance, []))]).

    
jmethod('JcAddFileValidationView', i, jm_isValid, [],
    [nop,
        try([
            local(l_command, send(send(this, jm_getRequestHashMap, []), jm_get, [sf('JcGLOBALS2', 'ADMINCOMMAND')])),
            if(or(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_command]), and(ne(send(l_command, jm_compareTo, [sf('JcAddFileValidationView', 'ADDPRODUCT')]), 0), ne(send(l_command, jm_compareTo, [sf('JcAddFileValidationView', 'ADDANOTHERDOWNLOADABLE')]), 0))), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, [cat(str("Invalid AdminCommand="), str(l_command)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            try([
                local(l_inventoryEntity, send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, [])),
                set(fld(this, f_itemInterface), send(l_inventoryEntity, jm_getItem, [fld(this, f_id)]))], [c(['JcMoneyException'], l_e, [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_AddFileValidationView), jm_put, ["Existing Item With MoneyException", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], [])])], none),
            if(eq(fld(this, f_itemInterface), null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, ["Item Does Not Exist", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            if(eq(send(new('JcBasicItemValidation', [fld(this, f_itemInterface)]), jm_isValid, []), false), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, ["BasicItem is not valid", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])])),
            local(l_fullCategory, send(send(send(send(new('JcStringMaker', []), jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])]), jm_append, [send(l_storeFrontInterface, jm_getCurrentHostNamePath, [])]), jm_append, [send(fld(this, f_itemInterface), jm_getCategory, [])]), jm_toString, [])),
            local(l_categoryFile, scall('JcAbFile', jm_createAbFile, [l_fullCategory])),
            if(not(send(l_categoryFile, jm_isDirectory, [])), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, [cat(str("Category Does Not Exist: "), str(l_fullCategory)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            local(l_downloadableFileObject, send(send(this, jm_getRequestHashMap, []), jm_get, [sf('JcDownloadItemData', 'FILE')])),
            if(send(scall('JcHttpFileUploadUtil', jm_getInstance, []), jm_isValid, [l_downloadableFileObject]), [
                local(l_fileItem, l_downloadableFileObject),
                local(l_fileName, send(l_fileItem, jm_getName, [])),
                local(l_size, send(l_fileItem, jm_getSize, [])),
                do(scall('JcHttpFileUploadUtil', jm_log, [l_fileItem])),
                if(eq(send(this, jm_isValid, [l_fileName, l_size]), false), [
                    ret(false)], [
                    do(send(this, jm_processFile, [l_fileItem])),
                    do(send(send(this, jm_getRequestHashMap, []), jm_put, [sf('JcDownloadItemData', 'SIZE'), str(l_size)]))])], [
                do(send(send(this, jm_getRequestHashMap, []), jm_remove, [sf('JcDownloadItemData', 'FILE')]))]),
            local(l_licenseFileObject, send(send(this, jm_getRequestHashMap, []), jm_get, [sf('JcDownloadItemData', 'LICENSE_FILE')])),
            if(send(scall('JcHttpFileUploadUtil', jm_getInstance, []), jm_isValid, [l_licenseFileObject]), [
                local(l_fileItem, l_licenseFileObject),
                local(l_fileName, send(l_fileItem, jm_getName, [])),
                local(l_size, send(l_fileItem, jm_getSize, [])),
                do(scall('JcHttpFileUploadUtil', jm_log, [l_fileItem])),
                if(eq(send(this, jm_isValid, [l_fileName, l_size]), false), [], [
                    do(send(this, jm_processFile, [l_fileItem]))])], [
                do(send(send(this, jm_getRequestHashMap, []), jm_remove, [sf('JcDownloadItemData', 'LICENSE_FILE')]))]),
            local(l_extraFilesObject, send(send(this, jm_getRequestHashMap, []), jm_get, [sf('JcDownloadItemData', 'EXTRA_FILES')])),
            if(send(scall('JcHttpFileUploadUtil', jm_getInstance, []), jm_isValid, [l_extraFilesObject]), [
                local(l_fileItem, l_extraFilesObject),
                local(l_fileName, send(l_fileItem, jm_getName, [])),
                local(l_size, send(l_fileItem, jm_getSize, [])),
                do(scall('JcHttpFileUploadUtil', jm_log, [l_fileItem])),
                if(eq(send(this, jm_isValid, [l_fileName, l_size]), false), [], [
                    do(send(this, jm_processFile, [l_fileItem])),
                    do(send(this, jm_unzip, [l_fileItem]))])], [
                do(send(send(this, jm_getRequestHashMap, []), jm_remove, [sf('JcDownloadItemData', 'EXTRA_FILES')]))]),
            local(l_hashMap, send(this, jm_getRequestHashMap, [])),
            do(send(l_hashMap, jm_put, [fld(fld(this, f_basicItemData_AddFileValidationView), f_ID), send(fld(this, f_itemInterface), jm_getId, [])])),
            local(l_licenseObject, send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'LICENSE_FILE')])),
            if(ne(l_licenseObject, null), [
                do(send(l_hashMap, jm_put, [sf('JcDownloadItemData', 'LICENSE_FILE'), send(l_licenseObject, jm_getName, [])]))], [
                do(send(l_hashMap, jm_put, [sf('JcDownloadItemData', 'LICENSE_FILE'), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]),
            local(l_fileObject, send(l_hashMap, jm_get, [sf('JcDownloadItemData', 'FILE')])),
            if(ne(l_fileObject, null), [
                do(send(l_hashMap, jm_put, [sf('JcDownloadItemData', 'FILE'), send(l_fileObject, jm_getName, [])]))], [
                do(send(l_hashMap, jm_put, [sf('JcDownloadItemData', 'FILE'), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]),
            set(fld(this, f_downloadableItem), new('JcDownloadableItem', [l_hashMap])),
            local(l_downloadableItemValidation, new('JcDownloadableItemValidation', [fld(this, f_downloadableItem)])),
            if(eq(send(l_downloadableItemValidation, jm_isValid, []), false), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, ["DownloadableItem is not valid", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_AddFileValidationView), jm_put, ["Exception in validation", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAddFileValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcAddFileValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcAddFileValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            local(l_command, send(send(this, jm_getRequestHashMap, []), jm_get, [sf('JcGLOBALS2', 'ADMINCOMMAND')])),
            if(or(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_command]), and(ne(send(l_command, jm_compareTo, [sf('JcAddFileValidationView', 'ADDPRODUCT')]), 0), ne(send(l_command, jm_compareTo, [sf('JcAddFileValidationView', 'ADDANOTHERDOWNLOADABLE')]), 0))), [
                ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))], []),
            if(eq(fld(this, f_itemInterface), null), [
                local(l_ITEM_NOT_FOUND, "Item Does Not Exist"),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, [l_ITEM_NOT_FOUND, this, "validationInfo()"]))], []),
                ret(l_ITEM_NOT_FOUND)], []),
            local(l_basicItemValidation, new('JcBasicItemValidation', [fld(this, f_itemInterface)])),
            if(eq(send(l_basicItemValidation, jm_isValid, []), false), [
                do(send(l_stringBuffer, jm_append, [send(l_basicItemValidation, jm_validationInfo, [])])),
                do(send(l_stringBuffer, jm_append, ["<br/>"]))], []),
            local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])])),
            local(l_fullCategory, send(send(send(send(new('JcStringMaker', []), jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])]), jm_append, [send(l_storeFrontInterface, jm_getCurrentHostNamePath, [])]), jm_append, [send(fld(this, f_itemInterface), jm_getCategory, [])]), jm_toString, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, [cat(str("Category: "), str(l_fullCategory)), this, "validationInfo()"]))], []),
            local(l_categoryFile, scall('JcAbFile', jm_createAbFile, [l_fullCategory])),
            if(not(send(l_categoryFile, jm_isDirectory, [])), [
                do(send(l_stringBuffer, jm_append, ["Category "])),
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_itemInterface), jm_getCategory, [])])),
                do(send(l_stringBuffer, jm_append, [" does not exist."])),
                do(send(l_stringBuffer, jm_append, ["<br />"]))], []),
            local(l_downloadableFileObject, send(send(this, jm_getRequestHashMap, []), jm_get, [sf('JcDownloadItemData', 'FILE')])),
            if(send(scall('JcHttpFileUploadUtil', jm_getInstance, []), jm_isValid, [l_downloadableFileObject]), [
                local(l_fileItem, l_downloadableFileObject),
                local(l_fileName, send(l_fileItem, jm_getName, [])),
                local(l_size, send(l_fileItem, jm_getSize, [])),
                do(send(this, jm_validationInfo, [l_stringBuffer, l_fileName, l_size]))], [
                do(send(l_stringBuffer, jm_append, ["Download File Missing"])),
                do(send(l_stringBuffer, jm_append, ["<br/>"]))]),
            local(l_licenseFileObject, send(send(this, jm_getRequestHashMap, []), jm_get, [sf('JcDownloadItemData', 'LICENSE_FILE')])),
            if(send(scall('JcHttpFileUploadUtil', jm_getInstance, []), jm_isValid, [l_licenseFileObject]), [
                local(l_fileItem, l_licenseFileObject),
                local(l_fileName, send(l_fileItem, jm_getName, [])),
                local(l_size, send(l_fileItem, jm_getSize, [])),
                do(send(this, jm_validationInfo, [l_stringBuffer, l_fileName, l_size]))], []),
            local(l_extraFilesObject, send(send(this, jm_getRequestHashMap, []), jm_get, [sf('JcDownloadItemData', 'EXTRA_FILES')])),
            if(send(scall('JcHttpFileUploadUtil', jm_getInstance, []), jm_isValid, [l_extraFilesObject]), [
                local(l_fileItem, l_extraFilesObject),
                local(l_fileName, send(l_fileItem, jm_getName, [])),
                local(l_size, send(l_fileItem, jm_getSize, [])),
                do(send(this, jm_validationInfo, [l_stringBuffer, l_fileName, l_size]))], []),
            if(ne(fld(this, f_downloadableItem), null), [
                local(l_downloadableItemValidation, new('JcDownloadableItemValidation', [fld(this, f_downloadableItem)])),
                if(eq(send(l_downloadableItemValidation, jm_isValid, []), false), [
                    local(l_log, send(l_downloadableItemValidation, jm_validationInfo, [])),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                        do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, [l_log, this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                    do(send(l_stringBuffer, jm_append, [l_log])),
                    do(send(l_stringBuffer, jm_append, ["<br/>"]))], [])], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_AddFileValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcAddFileValidationView', i, jm_isValid, [l_fileName, l_size],
    [nop,
        local(l_fileData, scall('JcFileData', jm_getInstance, [])),
        if(cmp(gt, l_size, conv(l, fld(l_fileData, f_MINDOWNLOADABLEFILESIZE))), [
            if(cmp(lt, l_size, conv(l, fld(l_fileData, f_MAXDOWNLOADABLEFILESIZE))), [
                if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [l_fileName, fld(l_fileData, f_MINLEN), fld(l_fileData, f_MAXLEN)])), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                        local(l_stringBuffer, new('JcStringMaker', [])),
                        do(send(l_stringBuffer, jm_append, ["File name is not valid: "])),
                        do(send(l_stringBuffer, jm_append, [l_fileName])),
                        do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                    ret(false)], [])], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, ["File Size To Large: "])),
                    do(send(l_stringBuffer, jm_appendlong, [l_size])),
                    do(send(l_stringBuffer, jm_append, [">"])),
                    do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MAXDOWNLOADABLEFILESIZE)])),
                    do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)])], [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["File Size To Small: "])),
                do(send(l_stringBuffer, jm_appendlong, [l_size])),
                do(send(l_stringBuffer, jm_append, [">"])),
                do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MINDOWNLOADABLEFILESIZE)])),
                do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            ret(false)]),
        ret(true)]).

    
jmethod('JcAddFileValidationView', i, jm_validationInfo, [l_stringBuffer, l_fileName, l_size],
    [nop,
        local(l_fileData, scall('JcFileData', jm_getInstance, [])),
        if(cmp(gt, l_size, conv(l, fld(l_fileData, f_MINDOWNLOADABLEFILESIZE))), [
            if(cmp(lt, l_size, conv(l, fld(l_fileData, f_MAXDOWNLOADABLEFILESIZE))), [
                if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [l_fileName, fld(l_fileData, f_MINLEN), fld(l_fileData, f_MAXLEN)])), [
                    do(send(l_stringBuffer, jm_append, ["File Name must be more than "])),
                    do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MINLEN)])),
                    do(send(l_stringBuffer, jm_append, [" and less than "])),
                    do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MAXLEN)])),
                    do(send(l_stringBuffer, jm_append, [" characters in length: "])),
                    do(send(l_stringBuffer, jm_append, [l_fileName])),
                    do(send(l_stringBuffer, jm_append, ["<br/>"]))], [])], [
                do(send(l_stringBuffer, jm_append, ["File Is Not The Right Size. "])),
                do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MINDOWNLOADABLEFILESIZE)])),
                do(send(l_stringBuffer, jm_append, ["< >"])),
                do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MAXDOWNLOADABLEFILESIZE)])),
                do(send(l_stringBuffer, jm_append, ["<br/>"]))])], [])]).

    
jmethod('JcAddFileValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcDownloadableInventoryItemView', jm_getTransformInfoInterface, []))]).

