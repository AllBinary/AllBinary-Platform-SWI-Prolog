% Generated Code Do Not Modify

jclass('JcAddFileValidationView', 'JcInventoryItemView', ['JcValidationComponentInterface'], [f_logUtil_AddFileValidationView = null, f_basicItemData_AddFileValidationView = null], ['ADDPRODUCT' = null, 'NEXTSTEP' = null], 'views.admin.inventory', class).

jmethod('JcAddFileValidationView', s, jclinit, [],
    [nop,
        do(scall('JcInventoryItemView', jclinit, [])),
        set(sf('JcAddFileValidationView', 'ADDPRODUCT'), "Add Product"),
        set(sf('JcAddFileValidationView', 'NEXTSTEP'), cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_NEXT)), str(" Step")))]).

    
jmethod('JcAddFileValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcAddFileValidationView', jinit_JcAddFileValidationView, [l_transformInfoInterface], false))]).

jmethod('JcAddFileValidationView', i, jinit_JcAddFileValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcInventoryItemView', jinit_JcInventoryItemView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_AddFileValidationView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicItemData_AddFileValidationView), scall('JcBasicItemData', jm_getInstance, []))]).

    
jmethod('JcAddFileValidationView', i, jm_isValid, [],
    [nop,
        try([
            local(l_command, send(send(this, jm_getRequestHashMap, []), jm_get, [sf('JcGLOBALS2', 'ADMINCOMMAND')])),
            if(or(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_command]), and(ne(send(l_command, jm_compareTo, [sf('JcAddFileValidationView', 'ADDPRODUCT')]), 0), ne(send(l_command, jm_compareTo, [sf('JcAddFileValidationView', 'NEXTSTEP')]), 0))), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, ["Invalid AdminCommand: "])),
                    do(send(l_stringBuffer, jm_append, [l_command])),
                    do(send(l_stringBuffer, jm_append, [" must be: "])),
                    do(send(l_stringBuffer, jm_append, [sf('JcAddFileValidationView', 'ADDPRODUCT')])),
                    do(send(l_stringBuffer, jm_append, [" or "])),
                    do(send(l_stringBuffer, jm_append, [sf('JcAddFileValidationView', 'NEXTSTEP')])),
                    do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            local(l_basicItemValidation, new('JcBasicItemValidation', [fld(this, f_itemInterface)])),
            if(eq(send(l_basicItemValidation, jm_isValid, []), false), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, [send(l_basicItemValidation, jm_validationInfo, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])])),
            do(send(fld(this, f_itemInterface), jm_setCategory, [cat(str(send(l_storeFrontInterface, jm_getCategoryPath, [])), str(send(fld(this, f_itemInterface), jm_getCategory, [])))])),
            local(l_fullCategory, send(send(send(send(new('JcStringMaker', []), jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])]), jm_append, [send(l_storeFrontInterface, jm_getCurrentHostNamePath, [])]), jm_append, [send(fld(this, f_itemInterface), jm_getCategory, [])]), jm_toString, [])),
            local(l_categoryFile, scall('JcAbFile', jm_createAbFile, [l_fullCategory])),
            if(not(send(l_categoryFile, jm_isDirectory, [])), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, [cat(str("Category Does Not Exist: "), str(l_fullCategory)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            if(ne(send(send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, []), jm_getItem, [send(fld(this, f_itemInterface), jm_getId, [])]), null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, ["Item Already Exists", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            local(l_imageFileItemObject, send(send(this, jm_getRequestHashMap, []), jm_get, [fld(fld(this, f_basicItemData_AddFileValidationView), f_IMAGE)])),
            if(send(scall('JcHttpFileUploadUtil', jm_getInstance, []), jm_isValid, [l_imageFileItemObject]), [
                local(l_fileItem, l_imageFileItemObject),
                local(l_fileName, send(l_fileItem, jm_getName, [])),
                local(l_size, send(l_fileItem, jm_getSize, [])),
                do(scall('JcHttpFileUploadUtil', jm_log, [l_fileItem])),
                if(eq(send(this, jm_isValid, [l_fileName, l_size]), false), [
                    ret(false)], [])], []),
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
            if(or(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_command]), and(ne(send(l_command, jm_compareTo, [sf('JcAddFileValidationView', 'ADDPRODUCT')]), 0), ne(send(l_command, jm_compareTo, [sf('JcAddFileValidationView', 'NEXTSTEP')]), 0))), [
                ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))], []),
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
                do(send(l_stringBuffer, jm_append, [" does not exist.<br />"]))], []),
            try([
                if(ne(send(send(scall('JcInventoryEntityFactory', jm_getInstance, []), jm_getInventoryEntityInstance, []), jm_getItem, [send(fld(this, f_itemInterface), jm_getId, [])]), null), [
                    do(send(l_stringBuffer, jm_append, ["Id is already in use. Refresh the page for a valid id.<br/>"]))], [])], [c(['JcMoneyException'], l_e, [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, ["Existing Item With MoneyException", this, "validationInfo()"]))], [])])], none),
            local(l_anyType, send(send(this, jm_getRequestHashMap, []), jm_get, [fld(fld(this, f_basicItemData_AddFileValidationView), f_IMAGE)])),
            if(send(scall('JcHttpFileUploadUtil', jm_getInstance, []), jm_isValid, [l_anyType]), [
                local(l_fileItem, l_anyType),
                local(l_fileName, send(l_fileItem, jm_getName, [])),
                local(l_fileItemFieldName, send(l_fileItem, jm_getFieldName, [])),
                local(l_size, send(l_fileItem, jm_getSize, [])),
                do(send(this, jm_validationInfo, [l_stringBuffer, l_fileName, l_fileItemFieldName, l_size]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_AddFileValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcAddFileValidationView', i, jm_isValid, [l_fileName, l_size],
    [nop,
        local(l_fileData, scall('JcFileData', jm_getInstance, [])),
        if(cmp(gt, l_size, conv(l, fld(l_fileData, f_MINIMAGEFILESIZE))), [
            if(cmp(lt, l_size, conv(l, fld(l_fileData, f_MAXIMAGEFILESIZE))), [
                if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [l_fileName, fld(l_fileData, f_MINLEN), fld(l_fileData, f_MAXLEN)])), [
                    ret(false)], [
                    local(l_pathData, scall('JcAbPathData', jm_getInstance, [])),
                    local(l_extension, send(l_pathData, jm_getExtension, [l_fileName])),
                    local(l_uploadMedia, scall('JcUploadMediaSingleton', jm_getInstance, [])),
                    if(and(not(send(l_uploadMedia, jm_isWriterSupported, [l_extension])), not(send(l_uploadMedia, jm_isReaderSupported, [l_extension]))), [
                        ret(false)], [])])], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, ["File Size To Large: "])),
                    do(send(l_stringBuffer, jm_appendlong, [l_size])),
                    do(send(l_stringBuffer, jm_append, [">"])),
                    do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MAXIMAGEFILESIZE)])),
                    do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)]),
            do(send(this, jm_processImageFiles, []))], [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["File Size To Small: "])),
                do(send(l_stringBuffer, jm_appendlong, [l_size])),
                do(send(l_stringBuffer, jm_append, [">"])),
                do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MINIMAGEFILESIZE)])),
                do(send(fld(this, f_logUtil_AddFileValidationView), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            ret(false)]),
        ret(true)]).

    
jmethod('JcAddFileValidationView', i, jm_validationInfo, [l_stringBuffer, l_fileName, l_fileItemFieldName, l_size],
    [nop,
        local(l_fileData, scall('JcFileData', jm_getInstance, [])),
        if(cmp(gt, l_size, conv(l, fld(l_fileData, f_MINIMAGEFILESIZE))), [
            if(eq(send(l_fileItemFieldName, jm_compareTo, [fld(fld(this, f_basicItemData_AddFileValidationView), f_IMAGE)]), 0), [
                if(cmp(lt, l_size, conv(l, fld(l_fileData, f_MAXIMAGEFILESIZE))), [
                    if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [l_fileName, fld(l_fileData, f_MINLEN), fld(l_fileData, f_MAXLEN)])), [
                        do(send(l_stringBuffer, jm_append, ["FileName must be >"])),
                        do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MINLEN)])),
                        do(send(l_stringBuffer, jm_append, [" and <"])),
                        do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MAXLEN)])),
                        do(send(l_stringBuffer, jm_append, ["<br/>"]))], [
                        local(l_pathData, scall('JcAbPathData', jm_getInstance, [])),
                        local(l_extension, send(l_pathData, jm_getExtension, [l_fileName])),
                        local(l_uploadMedia, scall('JcUploadMediaSingleton', jm_getInstance, [])),
                        if(and(not(send(l_uploadMedia, jm_isWriterSupported, [l_extension])), not(send(l_uploadMedia, jm_isReaderSupported, [l_extension]))), [
                            do(send(l_stringBuffer, jm_append, ["Image type: "])),
                            do(send(l_stringBuffer, jm_append, [l_extension])),
                            do(send(l_stringBuffer, jm_append, [" not supported.<br />"]))], [])])], [
                    do(send(l_stringBuffer, jm_append, ["Image File Is To Large. "])),
                    do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MINIMAGEFILESIZE)])),
                    do(send(l_stringBuffer, jm_append, [" < > "])),
                    do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MAXIMAGEFILESIZE)])),
                    do(send(l_stringBuffer, jm_append, ["<br/>"]))])], [])], [
            do(send(l_stringBuffer, jm_append, ["Image File Is To Small. "])),
            do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MINIMAGEFILESIZE)])),
            do(send(l_stringBuffer, jm_append, [" < > "])),
            do(send(l_stringBuffer, jm_appendint, [fld(l_fileData, f_MAXIMAGEFILESIZE)])),
            do(send(l_stringBuffer, jm_append, ["<br/>"]))])]).

    
jmethod('JcAddFileValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcInventoryItemView', jm_getTransformInfoInterface, []))]).

