% Generated Code Do Not Modify

jclass('JcBasicOptionItemsHelper', 'JcBasicTable', [], [f_logUtil = null, f_portion = null], [], 'admin.taghelpers', class).

jmethod('JcBasicOptionItemsHelper', s, jclinit, [],
    [nop,
        do(scall('JcBasicTable', jclinit, []))]).

    
jmethod('JcBasicOptionItemsHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcBasicOptionItemsHelper', jinit_JcBasicOptionItemsHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcBasicOptionItemsHelper', i, jinit_JcBasicOptionItemsHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcBasicTable', jinit_JcBasicTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_portion), new('JcPortion', [l_hashMap]))]).

    
jmethod('JcBasicOptionItemsHelper', i, jm_create, [],
    [nop,
        try([
            local(l_success, send(send(scall('JcBasicOptionItemsEntityFactory', jm_getInstance, []), jm_getBasicOptionItemsEntityInstance, []), jm_createTable, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "create()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to create table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "create()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBasicOptionItemsHelper', i, jm_drop, [],
    [nop,
        try([
            local(l_success, send(send(scall('JcBasicOptionItemsEntityFactory', jm_getInstance, []), jm_getBasicOptionItemsEntityInstance, []), jm_dropTable, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, fld(fld(this, f_commonStrings), f_DROP)]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to drop pricing tables"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_DROP), l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBasicOptionItemsHelper', i, jm_restore, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_basicOptionItemsEntity, send(scall('JcBasicOptionItemsEntityFactory', jm_getInstance, []), jm_getBasicOptionItemsEntityInstance, [])),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_restoreTable, [l_basicOptionItemsEntity, fld(this, f_portion)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "restore()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to restore backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "restore()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBasicOptionItemsHelper', i, jm_backup, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_backupTable, [send(scall('JcBasicOptionItemsEntityFactory', jm_getInstance, []), jm_getBasicOptionItemsEntityInstance, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "backup()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to make backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "backup()", l_e]))], []),
            ret(l_error)])], none)]).

