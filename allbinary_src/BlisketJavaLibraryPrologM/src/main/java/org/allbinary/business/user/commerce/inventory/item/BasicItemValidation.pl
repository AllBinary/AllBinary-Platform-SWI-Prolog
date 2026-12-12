% Generated Code Do Not Modify

jclass('JcBasicItemValidation', 'JcValidation', [], [f_logUtil = null, f_MAXWEIGHT = 0, f_MAXPRICE = 0, f_itemInterface = null], [], 'org.allbinary.business.user.commerce.inventory.item', class).

jmethod('JcBasicItemValidation', s, jclinit, [],
    [nop,
        do(scall('JcValidation', jclinit, []))]).

    
jmethod('JcBasicItemValidation', s, jnew, [l_itemInterface],
    [ret(alloc('JcBasicItemValidation', jinit_JcBasicItemValidation, [l_itemInterface], false))]).

jmethod('JcBasicItemValidation', i, jinit_JcBasicItemValidation, [l_itemInterface],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_MAXWEIGHT), 14),
        set(fld(this, f_MAXPRICE), 14),
        set(fld(this, f_itemInterface), l_itemInterface)]).

    
jmethod('JcBasicItemValidation', i, jm_isValid, [],
    [nop,
        try([
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getId, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getId, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getId, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                ret(false)], []),
            local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
            if(and(ne(send(fld(this, f_itemInterface), jm_getId, []), null), not(send(l_stringValidationUtil, jm_isNumber, [send(fld(this, f_itemInterface), jm_getId, [])]))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getNumber, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getNumber, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getNumber, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                ret(false)], []),
            if(and(ne(send(fld(this, f_itemInterface), jm_getNumber, []), null), not(send(l_stringValidationUtil, jm_isNumber, [send(fld(this, f_itemInterface), jm_getNumber, [])]))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getInBaskets, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getInBaskets, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getInBaskets, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                ret(false)], []),
            if(and(ne(send(fld(this, f_itemInterface), jm_getInBaskets, []), null), not(send(l_stringValidationUtil, jm_isNumber, [send(fld(this, f_itemInterface), jm_getInBaskets, [])]))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getWeight, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getWeight, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getWeight, []), jm_length, []), fld(this, f_MAXWEIGHT))), [
                ret(false)], []),
            if(and(ne(send(fld(this, f_itemInterface), jm_getWeight, []), null), not(send(l_stringValidationUtil, jm_isNumber, [send(fld(this, f_itemInterface), jm_getWeight, [])]))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getEnabled, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getEnabled, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getEnabled, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getNewOrUsed, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getNewOrUsed, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getNewOrUsed, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getSummary, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getSummary, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getSummary, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getDescription, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getDescription, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getDescription, []), jm_length, []), sf('JcAbSqlData', 'MAXBLOB'))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getKeywords, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getKeywords, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getKeywords, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getCategory, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getCategory, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getCategory, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getType, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getType, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getType, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                ret(false)], []),
            if(or(eq(send(fld(this, f_itemInterface), jm_getPrice, []), null), not(send(send(fld(this, f_itemInterface), jm_getPrice, []), jm_isValid, []))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getCustoms, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getCustoms, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getCustoms, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getDownloads, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getDownloads, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getDownloads, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getGroups, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getGroups, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getGroups, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getOptions, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getOptions, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getOptions, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getPermissions, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getPermissions, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getPermissions, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                ret(false)], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getSpecials, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getSpecials, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getSpecials, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                ret(false)], []),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcBasicItemValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getId, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getId, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getId, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Id is invalid. Must be number < "), str(sf('JcAbSqlData', 'MAXNUM')))), str(" and > 0 digits.<br />"))]))], []),
            local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
            if(and(ne(send(fld(this, f_itemInterface), jm_getId, []), null), not(send(l_stringValidationUtil, jm_isNumber, [send(fld(this, f_itemInterface), jm_getId, [])]))), [
                do(send(l_stringBuffer, jm_append, ["Id is invalid. Must be > 0.<br />"]))], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getNumber, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getNumber, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getNumber, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Number of items is invalid. Must be number < "), str(sf('JcAbSqlData', 'MAXNUM')))), str(" and > 0 digits.<br />"))]))], []),
            if(and(ne(send(fld(this, f_itemInterface), jm_getNumber, []), null), not(send(l_stringValidationUtil, jm_isNumber, [send(fld(this, f_itemInterface), jm_getNumber, [])]))), [
                do(send(l_stringBuffer, jm_append, ["Number of items value is not a valid number.<br />"]))], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getInBaskets, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getInBaskets, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getInBaskets, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Number in baskets is invalid. Must be < "), str(sf('JcAbSqlData', 'MAXNUM')))), str(" and > 0 digits.<br />"))]))], []),
            if(and(ne(send(fld(this, f_itemInterface), jm_getInBaskets, []), null), not(send(l_stringValidationUtil, jm_isNumber, [send(fld(this, f_itemInterface), jm_getInBaskets, [])]))), [
                do(send(l_stringBuffer, jm_append, ["In Baskets value is not a valid number.<br />"]))], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getWeight, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getWeight, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getWeight, []), jm_length, []), fld(this, f_MAXWEIGHT))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Weight value is invalid. Must be < "), str(fld(this, f_MAXWEIGHT)))), str(" and > 0 digits.<br />"))]))], []),
            if(and(ne(send(fld(this, f_itemInterface), jm_getWeight, []), null), not(send(l_stringValidationUtil, jm_isNumber, [send(fld(this, f_itemInterface), jm_getWeight, [])]))), [
                do(send(l_stringBuffer, jm_append, ["Weight value is not a valid number.<br />"]))], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getEnabled, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getEnabled, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getEnabled, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("For Sale value is invalid. Must be < "), str(sf('JcAbSqlData', 'MAXSTRING')))), str(" and > 0 characters long.<br />"))]))], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getNewOrUsed, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getNewOrUsed, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getNewOrUsed, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("New Or Used value is invalid. Must be < "), str(sf('JcAbSqlData', 'MAXSTRING')))), str(" and > 0 characters long.<br />"))]))], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getSummary, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getSummary, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getSummary, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Summary value is invalid. Must be < "), str(sf('JcAbSqlData', 'MAXSTRING')))), str(" and > 0 characters long.<br />"))]))], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getDescription, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getDescription, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getDescription, []), jm_length, []), sf('JcAbSqlData', 'MAXBLOB'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Description value is invalid. Must be < "), str(sf('JcAbSqlData', 'MAXBLOB')))), str(" and > 0 characters long.<br />"))]))], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getKeywords, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getKeywords, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getKeywords, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Keywords value is invalid. Must be < "), str(sf('JcAbSqlData', 'MAXSTRING')))), str(" and > 0 characters long.<br />"))]))], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getCategory, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getCategory, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getCategory, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Category value is invalid. Must be < "), str(sf('JcAbSqlData', 'MAXSTRING')))), str(" and > 0 characters long.<br />"))]))], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getType, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getType, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getType, []), jm_length, []), sf('JcAbSqlData', 'MAXSTRING'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Type value is invalid. Must be < "), str(sf('JcAbSqlData', 'MAXSTRING')))), str(" and > 0 characters long.<br />"))]))], []),
            if(or(eq(send(fld(this, f_itemInterface), jm_getPrice, []), null), not(send(send(fld(this, f_itemInterface), jm_getPrice, []), jm_isValid, []))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Price value is invalid. Must be < "), str(fld(this, f_MAXPRICE)))), str(" and > 0 in length.<br />"))]))], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getCustoms, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getCustoms, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getCustoms, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Custom items value is invalid. Must be number < "), str(sf('JcAbSqlData', 'MAXNUM')))), str(" and > 0 digits.<br />"))]))], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getDownloads, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getDownloads, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getDownloads, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Downloadable item value is invalid. Must be number < "), str(sf('JcAbSqlData', 'MAXNUM')))), str(" and > 0 digits.<br />"))]))], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getGroups, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getGroups, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getGroups, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Group item value is invalid. Must be number < "), str(sf('JcAbSqlData', 'MAXNUM')))), str(" and > 0 digits.<br />"))]))], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getOptions, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getOptions, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getOptions, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Option item value is invalid. Must be number < "), str(sf('JcAbSqlData', 'MAXNUM')))), str(" and > 0 digits.<br />"))]))], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getPermissions, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getPermissions, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getPermissions, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Permission item value is invalid. Must be number < "), str(sf('JcAbSqlData', 'MAXNUM')))), str(" and > 0 digits.<br />"))]))], []),
            if(or(or(eq(send(fld(this, f_itemInterface), jm_getSpecials, []), null), cmp(lt, send(send(fld(this, f_itemInterface), jm_getSpecials, []), jm_length, []), 1)), cmp(gt, send(send(fld(this, f_itemInterface), jm_getSpecials, []), jm_length, []), sf('JcAbSqlData', 'MAXNUM'))), [
                do(send(l_stringBuffer, jm_append, [cat(str(cat(str("Special item value is invalid. Must be number < "), str(sf('JcAbSqlData', 'MAXNUM')))), str(" and > 0 digits.<br />"))]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcBasicItemValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcBasicItemValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcValidation', jm_toValidationInfoNode, [l_document]))], []),
        ret(null)]).

