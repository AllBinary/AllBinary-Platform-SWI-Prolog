% Generated Code Do Not Modify

jclass('JcStoreFrontsHelper', 'JcBasicTable', [], [f_logUtil = null, f_portion = null, f_commonPhoneStrings = null], ['CLASS' = null, 'TEXT' = null], 'admin.taghelpers', class).

jmethod('JcStoreFrontsHelper', s, jclinit, [],
    [nop,
        do(scall('JcBasicTable', jclinit, [])),
        set(sf('JcStoreFrontsHelper', 'CLASS'), "class"),
        set(sf('JcStoreFrontsHelper', 'TEXT'), "text")]).

    
jmethod('JcStoreFrontsHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcStoreFrontsHelper', jinit_JcStoreFrontsHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcStoreFrontsHelper', i, jinit_JcStoreFrontsHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcBasicTable', jinit_JcBasicTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonPhoneStrings), scall('JcCommonPhoneStrings', jm_getInstance, [])),
        set(fld(this, f_portion), new('JcPortion', [l_hashMap]))]).

    
jmethod('JcStoreFrontsHelper', i, jm_drop, [],
    [nop,
        try([
            local(l_success, send(send(scall('JcStoreFrontsEntityFactory', jm_getInstance, []), jm_getStoreFrontsEntityInstance, []), jm_dropTable, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, fld(fld(this, f_commonStrings), f_DROP)]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to drop storefronts table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_DROP), l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcStoreFrontsHelper', i, jm_create, [],
    [nop,
        try([
            local(l_success, send(send(scall('JcStoreFrontsEntityFactory', jm_getInstance, []), jm_getStoreFrontsEntityInstance, []), jm_createTable, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "create()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to create new storefronts table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "create()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcStoreFrontsHelper', i, jm_restore, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_restoreTable, [send(scall('JcStoreFrontsEntityFactory', jm_getInstance, []), jm_getStoreFrontsEntityInstance, []), fld(this, f_portion)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "restore()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to restore backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "restore()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcStoreFrontsHelper', i, jm_backup, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_backupTable, [send(scall('JcStoreFrontsEntityFactory', jm_getInstance, []), jm_getStoreFrontsEntityInstance, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "backup()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to make backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "backup()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcStoreFrontsHelper', i, jm_generateSelect, [],
    [nop,
        try([
            local(l_success, fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)),
            local(l_storeNamesVector, send(send(scall('JcStoreFrontsEntityFactory', jm_getInstance, []), jm_getStoreFrontsEntityInstance, []), jm_getStoreFrontNames, [])),
            local(l_storeSelect, new('JcHtmlSelect', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(fld(this, f_commonPhoneStrings), f_ONE), fld(scall('JcStoreFrontData', jm_getInstance, []), f_SELECTSTORENAME), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            do(send(l_storeSelect, jm_addAttribute, [sf('JcStoreFrontsHelper', 'CLASS'), sf('JcStoreFrontsHelper', 'TEXT')])),
            local(l_size, send(l_storeNamesVector, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_storeName, send(l_storeNamesVector, jm_get, [l_index])),
                do(send(l_storeSelect, jm_addOption, [l_storeName]))]),
            set(l_success, cat(str(l_success), str(l_storeSelect))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "generateSelect()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to generate storefronts select"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "generateSelect()", l_e]))], []),
            ret(l_error)])], none)]).

