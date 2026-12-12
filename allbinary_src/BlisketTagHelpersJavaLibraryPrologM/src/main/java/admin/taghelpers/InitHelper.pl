% Generated Code Do Not Modify

jclass('JcInitHelper', 'JcBasicTable', [], [f_logUtil = null], [], 'admin.taghelpers', class).

jmethod('JcInitHelper', s, jclinit, [],
    [nop,
        do(scall('JcBasicTable', jclinit, []))]).

    
jmethod('JcInitHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcInitHelper', jinit_JcInitHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcInitHelper', i, jinit_JcInitHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcBasicTable', jinit_JcBasicTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcInitHelper', i, jm_drop, [],
    [nop,
        try([
            if(send(new('JcInitInfoEntity', []), jm_dropTable, []), [
                ret("Table Dropped Successfully")], [
                ret("Failed To Drop Table")])], [c(['JcException'], l_e, [
            local(l_error, "Failed to drop log table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_DROP), l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcInitHelper', i, jm_create, [],
    [nop,
        try([
            ret(send(new('JcInitInfoEntity', []), jm_createTable, []))], [c(['JcException'], l_e, [
            local(l_error, "Failed to create new log table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "create()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcInitHelper', i, jm_view, [],
    [nop,
        try([
            local(l_success, "Fix Me"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "view()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to view Log table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcInitHelper', i, jm_restore, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_result, "Fix Me"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "restore()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to restore backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "restore()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcInitHelper', i, jm_backup, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_result, "Fix Me"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "backup()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to make backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "backup()", l_e]))], []),
            ret(l_error)])], none)]).

