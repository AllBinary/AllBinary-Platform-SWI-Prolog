% Generated Code Do Not Modify

jclass('JcUserHelper', 'JcTable', [], [f_logUtil = null, f_hashMap = null, f_pageContext = null, f_request = null, f_path = null, f_portion = null], [], 'admin.taghelpers', class).

jmethod('JcUserHelper', s, jclinit, [],
    [nop,
        do(scall('JcTable', jclinit, []))]).

    
jmethod('JcUserHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcUserHelper', jinit_JcUserHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcUserHelper', i, jinit_JcUserHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTable', jinit_JcTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_hashMap), l_hashMap),
        set(fld(this, f_pageContext), l_pageContext),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
        set(fld(this, f_path), cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)))),
        set(fld(this, f_portion), new('JcPortion', [l_hashMap]))]).

    
jmethod('JcUserHelper', i, jm_delete, [],
    [nop,
        try([
            local(l_requestHashMap, send(new('JcRequestParams', [fld(this, f_request)]), jm_toHashMap, [])),
            local(l_userName, new('JcUserName', [l_requestHashMap])),
            do(send(scall('JcUserEntityFactory', jm_getInstance, []), jm_deleteWhere, [sf('JcUserData', 'USERNAME'), send(l_userName, jm_get, [])])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Successfully Removed the user with "])),
            do(send(l_stringBuffer, jm_append, [sf('JcUserData', 'USERNAME')])),
            do(send(l_stringBuffer, jm_append, ["="])),
            do(send(l_stringBuffer, jm_append, [send(l_userName, jm_get, [])])),
            do(send(l_stringBuffer, jm_append, [" from to the user table"])),
            local(l_success, send(l_stringBuffer, jm_toString, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "delete()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, cat(str(cat(str("Failed to remove user with "), str(sf('JcUserData', 'USERNAME')))), str(" from User table"))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "delete()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcUserHelper', i, jm_insert, [],
    [nop,
        try([
            local(l_userInterface, scall('JcNewUserFactory', jm_getInstance, [fld(this, f_request), fld(this, f_hashMap)])),
            local(l_enable, send(fld(this, f_hashMap), jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_ENABLE)])),
            if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_enable])), [
                do(send(l_userInterface, jm_setEnable, [l_enable]))], []),
            local(l_values, send(l_userInterface, jm_toVector, [])),
            do(send(scall('JcUserEntityFactory', jm_getInstance, []), jm_insert, [l_values])),
            local(l_success, "New User Successfully added to the Users Table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "add()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to add User"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "add()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcUserHelper', i, jm_update, [],
    [nop,
        try([
            local(l_user, scall('JcNewUserFactory', jm_getInstance, [fld(this, f_request), fld(this, f_hashMap)])),
            local(l_values, send(l_user, jm_toHashMap, [])),
            do(send(scall('JcUserEntityFactory', jm_getInstance, []), jm_update, [send(l_user, jm_getUserName, []), l_values])),
            local(l_success, "New User Successfully added to the Users Table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "update()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to add User"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcUserHelper', i, jm_drop, [],
    [nop,
        try([
            local(l_success, send(scall('JcUserEntityFactory', jm_getInstance, []), jm_dropTable, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, fld(fld(this, f_commonStrings), f_DROP)]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to drop user table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_DROP), l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcUserHelper', i, jm_create, [],
    [nop,
        try([
            local(l_success, send(scall('JcUserEntityFactory', jm_getInstance, []), jm_createTable, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "create()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to create user table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "create()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcUserHelper', i, jm_restore, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_restoreTable, [scall('JcUserEntityFactory', jm_getInstance, []), fld(this, f_portion)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "restore()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to restore backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "restore()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcUserHelper', i, jm_backup, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_backupTable, [scall('JcUserEntityFactory', jm_getInstance, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPER)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "backup()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to make backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "backup()", l_e]))], []),
            ret(l_error)])], none)]).

