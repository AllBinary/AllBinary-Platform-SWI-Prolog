% Generated Code Do Not Modify

jclass('JcDownloadableItemValidation', 'JcValidation', [], [f_logUtil = null, f_downloadableItem = null], [], 'org.allbinary.business.user.commerce.inventory.item.download', class).

jmethod('JcDownloadableItemValidation', s, jclinit, [],
    [nop,
        do(scall('JcValidation', jclinit, []))]).

    
jmethod('JcDownloadableItemValidation', s, jnew, [l_downloadableItem],
    [ret(alloc('JcDownloadableItemValidation', jinit_JcDownloadableItemValidation, [l_downloadableItem], false))]).

jmethod('JcDownloadableItemValidation', i, jinit_JcDownloadableItemValidation, [l_downloadableItem],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_downloadableItem), l_downloadableItem)]).

    
jmethod('JcDownloadableItemValidation', i, jm_isValid, [],
    [nop,
        try([
            if(or(or(eq(send(fld(this, f_downloadableItem), jm_getId, []), null), cmp(lt, send(send(fld(this, f_downloadableItem), jm_getId, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_downloadableItem), jm_getId, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                ret(false)], []),
            if(and(ne(send(fld(this, f_downloadableItem), jm_getId, []), null), not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isNumber, [send(fld(this, f_downloadableItem), jm_getId, [])]))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_downloadableItem), jm_getSystem, []), null), cmp(lt, send(send(fld(this, f_downloadableItem), jm_getSystem, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_downloadableItem), jm_getSystem, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_downloadableItem), jm_getPlatform, []), null), cmp(lt, send(send(fld(this, f_downloadableItem), jm_getPlatform, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_downloadableItem), jm_getPlatform, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_downloadableItem), jm_getSpecialName, []), null), cmp(lt, send(send(fld(this, f_downloadableItem), jm_getSpecialName, []), jm_length, []), 0)), cmp(gt, send(send(fld(this, f_downloadableItem), jm_getSpecialName, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_downloadableItem), jm_getVersion, []), null), cmp(lt, send(send(fld(this, f_downloadableItem), jm_getVersion, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_downloadableItem), jm_getVersion, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_downloadableItem), jm_getChanges, []), null), cmp(lt, send(send(fld(this, f_downloadableItem), jm_getChanges, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_downloadableItem), jm_getChanges, []), jm_length, []), sf('JcAbSqlData', 'MAXBLOB'))), [
                ret(false)], []),
            if(eq(send(fld(this, f_downloadableItem), jm_getSize, []), null), [
                ret(false)], [
                local(l_size, send(send(fld(this, f_downloadableItem), jm_getSize, []), jm_toString, [])),
                if(or(cmp(lt, send(l_size, jm_length, []), 1), cmp(gt, send(l_size, jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                    ret(false)], [])]),
            if(eq(send(fld(this, f_downloadableItem), jm_getValidTime, []), null), [
                ret(false)], [
                local(l_size, send(send(fld(this, f_downloadableItem), jm_getValidTime, []), jm_toString, [])),
                if(or(cmp(lt, send(l_size, jm_length, []), 1), cmp(gt, send(l_size, jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                    ret(false)], [])]),
            if(eq(send(fld(this, f_downloadableItem), jm_getRetries, []), null), [
                ret(false)], [
                local(l_size, send(send(fld(this, f_downloadableItem), jm_getRetries, []), jm_toString, [])),
                if(or(cmp(lt, send(l_size, jm_length, []), 1), cmp(gt, send(l_size, jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                    ret(false)], [])]),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcDownloadableItemValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(or(or(eq(send(fld(this, f_downloadableItem), jm_getId, []), null), cmp(lt, send(send(fld(this, f_downloadableItem), jm_getId, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_downloadableItem), jm_getId, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                do(send(l_stringBuffer, jm_append, ["Id is invalid. Must be number < "])),
                do(send(l_stringBuffer, jm_appendint, [sf('JcAbSqlData', 'MAXNUM')])),
                do(send(l_stringBuffer, jm_append, [" and > 0 digits.<br/>"]))], []),
            if(and(ne(send(fld(this, f_downloadableItem), jm_getId, []), null), not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isNumber, [send(fld(this, f_downloadableItem), jm_getId, [])]))), [
                do(send(l_stringBuffer, jm_append, ["Id is invalid. Must be > 0.<br/>"]))], []),
            if(or(or(eq(send(fld(this, f_downloadableItem), jm_getSystem, []), null), cmp(lt, send(send(fld(this, f_downloadableItem), jm_getSystem, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_downloadableItem), jm_getSystem, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                do(send(l_stringBuffer, jm_append, ["System value is invalid. Must be < "])),
                do(send(l_stringBuffer, jm_appendint, [sf('JcAbSqlData', 'MAXSTRING')])),
                do(send(l_stringBuffer, jm_append, [" and > 0 characters long.<br/>"]))], []),
            if(or(or(eq(send(fld(this, f_downloadableItem), jm_getPlatform, []), null), cmp(lt, send(send(fld(this, f_downloadableItem), jm_getPlatform, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_downloadableItem), jm_getPlatform, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                do(send(l_stringBuffer, jm_append, ["Platform value is invalid. Must be < "])),
                do(send(l_stringBuffer, jm_appendint, [sf('JcAbSqlData', 'MAXSTRING')])),
                do(send(l_stringBuffer, jm_append, [" and > 0 characters long.<br/>"]))], []),
            if(or(or(eq(send(fld(this, f_downloadableItem), jm_getSpecialName, []), null), cmp(lt, send(send(fld(this, f_downloadableItem), jm_getSpecialName, []), jm_length, []), 0)), cmp(gt, send(send(fld(this, f_downloadableItem), jm_getSpecialName, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                do(send(l_stringBuffer, jm_append, ["Special Name value is invalid. Must be < "])),
                do(send(l_stringBuffer, jm_appendint, [sf('JcAbSqlData', 'MAXSTRING')])),
                do(send(l_stringBuffer, jm_append, [" and > 0 characters long.<br/>"]))], []),
            if(or(or(eq(send(fld(this, f_downloadableItem), jm_getVersion, []), null), cmp(lt, send(send(fld(this, f_downloadableItem), jm_getVersion, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_downloadableItem), jm_getVersion, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                do(send(l_stringBuffer, jm_append, ["Version value is invalid. Must be < "])),
                do(send(l_stringBuffer, jm_appendint, [sf('JcAbSqlData', 'MAXSTRING')])),
                do(send(l_stringBuffer, jm_append, [" and > 0 characters long.<br/>"]))], []),
            if(or(or(eq(send(fld(this, f_downloadableItem), jm_getChanges, []), null), cmp(lt, send(send(fld(this, f_downloadableItem), jm_getChanges, []), jm_length, []), 0)), cmp(gt, send(send(fld(this, f_downloadableItem), jm_getChanges, []), jm_length, []), sf('JcAbSqlData', 'MAXBLOB'))), [
                do(send(l_stringBuffer, jm_append, ["Changes value is invalid. Must be < "])),
                do(send(l_stringBuffer, jm_appendint, [sf('JcAbSqlData', 'MAXBLOB')])),
                do(send(l_stringBuffer, jm_append, [" and >= 0 characters long.<br/>"]))], []),
            if(eq(send(fld(this, f_downloadableItem), jm_getSize, []), null), [
                do(send(l_stringBuffer, jm_append, ["File Size is null"]))], [
                local(l_size, send(send(fld(this, f_downloadableItem), jm_getSize, []), jm_toString, [])),
                if(or(cmp(lt, send(l_size, jm_length, []), 1), cmp(gt, send(l_size, jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                    do(send(l_stringBuffer, jm_append, ["File Size is invalid. Must be number < "])),
                    do(send(l_stringBuffer, jm_appendint, [sf('JcAbSqlData', 'MAXNUM')])),
                    do(send(l_stringBuffer, jm_append, [" and > 0 digits.<br/>"]))], [])]),
            if(eq(send(fld(this, f_downloadableItem), jm_getValidTime, []), null), [
                do(send(l_stringBuffer, jm_append, ["Valid Time is null"]))], [
                local(l_size, send(send(fld(this, f_downloadableItem), jm_getValidTime, []), jm_toString, [])),
                if(or(cmp(lt, send(l_size, jm_length, []), 1), cmp(gt, send(l_size, jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                    do(send(l_stringBuffer, jm_append, ["Valid Time is invalid. Must be number < "])),
                    do(send(l_stringBuffer, jm_appendint, [sf('JcAbSqlData', 'MAXNUM')])),
                    do(send(l_stringBuffer, jm_append, [" and > 0 digits.<br/>"]))], [])]),
            if(eq(send(fld(this, f_downloadableItem), jm_getRetries, []), null), [
                do(send(l_stringBuffer, jm_append, ["Retries is null"]))], [
                local(l_size, send(send(fld(this, f_downloadableItem), jm_getRetries, []), jm_toString, [])),
                if(or(cmp(lt, send(l_size, jm_length, []), 1), cmp(gt, send(l_size, jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                    do(send(l_stringBuffer, jm_append, ["Retries is invalid. Must be number < "])),
                    do(send(l_stringBuffer, jm_appendint, [sf('JcAbSqlData', 'MAXNUM')])),
                    do(send(l_stringBuffer, jm_append, [" and > 0 digits.<br/>"]))], [])]),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcDownloadableItemValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcDownloadableItemValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcValidation', jm_toValidationInfoNode, [l_document]))], []),
        ret(null)]).

