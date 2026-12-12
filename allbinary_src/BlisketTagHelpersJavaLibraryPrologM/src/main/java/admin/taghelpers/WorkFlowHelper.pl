% Generated Code Do Not Modify

jclass('JcWorkFlowHelper', 'JcBasicTable', [], [f_logUtil = null, f_hashMap = null, f_pageContext = null, f_portion = null], [], 'admin.taghelpers', class).

jmethod('JcWorkFlowHelper', s, jclinit, [],
    [nop,
        do(scall('JcBasicTable', jclinit, []))]).

    
jmethod('JcWorkFlowHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcWorkFlowHelper', jinit_JcWorkFlowHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcWorkFlowHelper', i, jinit_JcWorkFlowHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcBasicTable', jinit_JcBasicTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_hashMap), l_hashMap),
        set(fld(this, f_pageContext), l_pageContext),
        set(fld(this, f_portion), new('JcPortion', [l_hashMap]))]).

    
jmethod('JcWorkFlowHelper', i, jm_drop, [],
    [nop,
        try([
            ret(send(send(scall('JcWorkFlowEntityFactory', jm_getInstance, []), jm_create2, []), jm_dropTable, []))], [c(['JcException'], l_e, [
            local(l_error, "Failed to drop view info table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_DROP), l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcWorkFlowHelper', i, jm_create, [],
    [nop,
        try([
            ret(send(send(scall('JcWorkFlowEntityFactory', jm_getInstance, []), jm_create2, []), jm_createTable, []))], [c(['JcException'], l_e, [
            local(l_error, "Failed to create workflow table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "create()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcWorkFlowHelper', i, jm_restore, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_restoreTable, [send(scall('JcWorkFlowEntityFactory', jm_getInstance, []), jm_create2, []), fld(this, f_portion)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "restore()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to restore backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "restore()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcWorkFlowHelper', i, jm_backup, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_backupTable, [send(scall('JcWorkFlowEntityFactory', jm_getInstance, []), jm_create2, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "backup()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to make backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "backup()", l_e]))], []),
            ret(l_error)])], none)]).

