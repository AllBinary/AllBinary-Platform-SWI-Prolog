% Generated Code Do Not Modify

jclass('JcUpdateFileValidationView', 'JcInventoryItemView', ['JcValidationComponentInterface'], [f_logUtil_UpdateFileValidationView = null], ['UPDATEPRODUCT' = null], 'views.admin.inventory', class).

jmethod('JcUpdateFileValidationView', s, jclinit, [],
    [nop,
        do(scall('JcInventoryItemView', jclinit, [])),
        set(sf('JcUpdateFileValidationView', 'UPDATEPRODUCT'), fld(scall('JcCommonStrings', jm_getInstance, []), f_UPDATE))]).

    
jmethod('JcUpdateFileValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcUpdateFileValidationView', jinit_JcUpdateFileValidationView, [l_transformInfoInterface], false))]).

jmethod('JcUpdateFileValidationView', i, jinit_JcUpdateFileValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcInventoryItemView', jinit_JcInventoryItemView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_UpdateFileValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcUpdateFileValidationView', i, jm_isValid, [],
    [nop,
        try([
            local(l_command, send(send(this, jm_getRequestHashMap, []), jm_get, [sf('JcGLOBALS2', 'ADMINCOMMAND')])),
            if(or(eq(l_command, null), ne(send(l_command, jm_compareTo, [sf('JcUpdateFileValidationView', 'UPDATEPRODUCT')]), 0)), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_UpdateFileValidationView), jm_putF, [cat(str("Invalid AdminCommand="), str(l_command)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            if(eq(send(new('JcBasicItemValidation', [fld(this, f_itemInterface)]), jm_isValid, []), false), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_UpdateFileValidationView), jm_putF, ["BasicItem is not valid", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])])),
            do(send(l_stringBuffer, jm_append, [send(l_storeFrontInterface, jm_getCurrentHostNamePath, [])])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_itemInterface), jm_getCategory, [])])),
            local(l_fullCategory, send(l_stringBuffer, jm_toString, [])),
            local(l_categoryFile, scall('JcAbFile', jm_createAbFile, [l_fullCategory])),
            if(not(send(l_categoryFile, jm_isDirectory, [])), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_UpdateFileValidationView), jm_putF, [cat(str("Category Does Not Exist: "), str(l_fullCategory)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            local(l_inventoryEntity, send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, [])),
            if(eq(send(l_inventoryEntity, jm_getItem, [send(fld(this, f_itemInterface), jm_getId, [])]), null), [
                ret(false)], []),
            local(l_anyType, send(send(this, jm_getRequestHashMap, []), jm_get, [fld(fld(this, f_basicItemData), f_IMAGE)])),
            if(send(scall('JcHttpFileUploadUtil', jm_getInstance, []), jm_isValid, [l_anyType]), [
                local(l_fileItem, l_anyType),
                local(l_size, send(l_fileItem, jm_getSize, [])),
                local(l_fileName, send(l_fileItem, jm_getName, [])),
                do(scall('JcHttpFileUploadUtil', jm_log, [l_fileItem])),
                if(eq(send(this, jm_isValid, [l_fileName, l_size]), false), [
                    ret(false)], [])], []),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_UpdateFileValidationView), jm_put, ["Exception in validation", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcUpdateFileValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcUpdateFileValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcUpdateFileValidationView', i, jm_validationInfo, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_command, send(send(this, jm_getRequestHashMap, []), jm_get, [sf('JcGLOBALS2', 'ADMINCOMMAND')])),
        if(or(eq(l_command, null), ne(send(l_command, jm_compareTo, [sf('JcUpdateFileValidationView', 'UPDATEPRODUCT')]), 0)), [
            ret(fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE))], []),
        do(send(l_stringBuffer, jm_append, [send(new('JcBasicItemValidation', [fld(this, f_itemInterface)]), jm_validationInfo, [])])),
        local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])])),
        local(l_fullCategory, cat(str(cat(str(scall('JcURLGLOBALS', jm_getWebappPath, [])), str(send(l_storeFrontInterface, jm_getCurrentHostNamePath, [])))), str(send(fld(this, f_itemInterface), jm_getCategory, [])))),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_UpdateFileValidationView), jm_putF, [cat(str("Category: "), str(l_fullCategory)), this, "validationInfo()"]))], []),
        try([
            if(eq(send(send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, []), jm_getItem, [send(fld(this, f_itemInterface), jm_getId, [])]), null), [
                do(send(l_stringBuffer, jm_append, ["Item does not exist.<br>"]))], [])], [c(['JcMoneyException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_UpdateFileValidationView), jm_putF, ["Existing Item With MoneyException", this, "validationInfo()"]))], [])])], none),
        local(l_anyType, send(send(this, jm_getRequestHashMap, []), jm_get, [fld(fld(this, f_basicItemData), f_IMAGE)])),
        if(send(scall('JcHttpFileUploadUtil', jm_getInstance, []), jm_isValid, [l_anyType]), [
            local(l_fileItem, l_anyType),
            local(l_size, send(l_fileItem, jm_getSize, [])),
            local(l_fileName, send(l_fileItem, jm_getName, [])),
            local(l_fileItemFieldName, send(l_fileItem, jm_getFieldName, [])),
            do(send(this, jm_validationInfo, [l_stringBuffer, l_fileName, l_fileItemFieldName, l_size]))], []),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcUpdateFileValidationView', i, jm_isValid, [l_fileName, l_size],
    [nop,
        local(l_fileData, scall('JcFileData', jm_getInstance, [])),
        if(cmp(gt, l_size, conv(l, fld(l_fileData, f_MINIMAGEFILESIZE))), [
            if(cmp(lt, l_size, conv(l, fld(l_fileData, f_MAXIMAGEFILESIZE))), [
                if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [l_fileName, fld(l_fileData, f_MINLEN), fld(l_fileData, f_MAXLEN)])), [
                    ret(false)], [])], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, ["File Size To Large: "])),
                    do(send(l_stringBuffer, jm_appendlong, [l_size])),
                    do(send(l_stringBuffer, jm_append, [">"])),
                    do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MAXIMAGEFILESIZE)])),
                    do(send(fld(this, f_logUtil_UpdateFileValidationView), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)]),
            do(send(this, jm_processImageFiles, []))], []),
        ret(true)]).

    
jmethod('JcUpdateFileValidationView', i, jm_validationInfo, [l_stringBuffer, l_fileName, l_fileItemFieldName, l_size],
    [nop,
        local(l_fileData, scall('JcFileData', jm_getInstance, [])),
        if(cmp(gt, l_size, conv(l, fld(l_fileData, f_MINIMAGEFILESIZE))), [
            if(eq(send(l_fileItemFieldName, jm_compareTo, [fld(fld(this, f_basicItemData), f_IMAGE)]), 0), [
                if(cmp(lt, l_size, conv(l, fld(l_fileData, f_MAXIMAGEFILESIZE))), [
                    if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [l_fileName, fld(l_fileData, f_MINLEN), fld(l_fileData, f_MAXLEN)])), [
                        do(send(l_stringBuffer, jm_append, ["FileName must be >"])),
                        do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MINLEN)])),
                        do(send(l_stringBuffer, jm_append, ["and <"])),
                        do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MAXLEN)])),
                        do(send(l_stringBuffer, jm_append, ["<br />"]))], [])], [
                    do(send(l_stringBuffer, jm_append, ["Image File Is Not The Right Size. "])),
                    do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MINIMAGEFILESIZE)])),
                    do(send(l_stringBuffer, jm_append, ["< > "])),
                    do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MAXIMAGEFILESIZE)])),
                    do(send(l_stringBuffer, jm_append, ["<br />"]))])], [])], [])]).

    
jmethod('JcUpdateFileValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcInventoryItemView', jm_getTransformInfoInterface, []))]).

