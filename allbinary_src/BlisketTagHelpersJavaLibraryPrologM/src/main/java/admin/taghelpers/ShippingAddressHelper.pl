% Generated Code Do Not Modify

jclass('JcShippingAddressHelper', 'JcBasicTable', [], [f_logUtil = null, f_stringUtil = null, f_weblisketSession = null, f_request = null, f_userName = null, f_streetAddress = null, f_portion = null], [], 'admin.taghelpers', class).

jmethod('JcShippingAddressHelper', s, jclinit, [],
    [nop,
        do(scall('JcBasicTable', jclinit, []))]).

    
jmethod('JcShippingAddressHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcShippingAddressHelper', jinit_JcShippingAddressHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcShippingAddressHelper', i, jinit_JcShippingAddressHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcBasicTable', jinit_JcBasicTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
        set(fld(this, f_weblisketSession), new('JcWeblisketSession', [l_hashMap, l_pageContext])),
        set(fld(this, f_portion), new('JcPortion', [l_hashMap])),
        do(send(this, jm_getAddressForm, []))]).

    
jmethod('JcShippingAddressHelper', i, jm_getAddressForm, [],
    [nop,
        set(fld(this, f_userName), send(fld(this, f_request), jm_getParameter, [sf('JcUserData', 'USERNAME')])),
        if(eq(fld(this, f_userName), null), [
            set(fld(this, f_userName), send(fld(this, f_request), jm_getParameter, [sf('JcWeblisketSessionData', 'REMOVABLEUSERNAME')]))], []),
        set(fld(this, f_streetAddress), new('JcStreetAddress', [fld(this, f_request)]))]).

    
jmethod('JcShippingAddressHelper', i, jm_drop, [],
    [nop,
        try([
            local(l_success, send(new('JcShippingAddressesEntity', [fld(fld(this, f_stringUtil), f_EMPTY_STRING)]), jm_drop, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, fld(fld(this, f_commonStrings), f_DROP)]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to drop Admin table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_DROP), l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcShippingAddressHelper', i, jm_create, [],
    [nop,
        try([
            local(l_success, send(new('JcShippingAddressesEntity', [fld(fld(this, f_stringUtil), f_EMPTY_STRING)]), jm_createTable, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "create()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to create user table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "create()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcShippingAddressHelper', i, jm_restore, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_restoreTable, [new('JcShippingAddressesEntity', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]), fld(this, f_portion)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "restore()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to restore backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "restore()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcShippingAddressHelper', i, jm_backup, [],
    [nop,
        try([
            local(l_success, "Backup Successful"),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_backupTable, [new('JcShippingAddressesEntity', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "backup()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to make backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "backup()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcShippingAddressHelper', i, jm_insert, [],
    [nop,
        try([
            local(l_success, "Successfully Added Shipping Address"),
            do(send(send(scall('JcShippingAddressesEntityFactory', jm_getInstance, []), jm_getInstance, [send(fld(this, f_weblisketSession), jm_getUserName, [])]), jm_add, [fld(this, f_streetAddress)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "insert"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to add Shipping streetAddress"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "insert", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcShippingAddressHelper', i, jm_update, [],
    [nop,
        try([
            local(l_success, "Successfully Updated Shipping Address"),
            do(send(send(scall('JcShippingAddressesEntityFactory', jm_getInstance, []), jm_getInstance, [send(fld(this, f_weblisketSession), jm_getUserName, [])]), jm_update, [fld(this, f_streetAddress)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Successfull update of a Users Shipping Address table", this, "update()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed update of a Users Shipping Address Table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcShippingAddressHelper', i, jm_setToBillingAddress, [],
    [nop,
        try([
            local(l_streetAddress, send(send(scall('JcBillingAddressesEntityFactory', jm_getInstance, []), jm_getInstance, [send(fld(this, f_weblisketSession), jm_getUserName, [])]), jm_getDefault, [])),
            if(ne(l_streetAddress, null), [
                do(send(send(scall('JcShippingAddressesEntityFactory', jm_getInstance, []), jm_getInstance, [send(fld(this, f_weblisketSession), jm_getUserName, [])]), jm_add, [l_streetAddress]))], [
                ret("No Billing Address")]),
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))], [c(['JcException'], l_e, [
            local(l_error, "Failed Setting Shipping address to Billing Address"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setToBillingAddress()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcShippingAddressHelper', i, jm_delete, [],
    [nop,
        try([
            local(l_success, "Successfully Removed Shipping Address"),
            do(send(send(scall('JcShippingAddressesEntityFactory', jm_getInstance, []), jm_getInstance, [send(fld(this, f_weblisketSession), jm_getUserName, [])]), jm_remove, [send(fld(this, f_streetAddress), jm_getId, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "remove()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to remove Shipping Address"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "remove()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcShippingAddressHelper', i, jm_set, [],
    [nop,
        try([
            local(l_success, "Successfully Set Shipping Address"),
            do(send(send(scall('JcShippingAddressesEntityFactory', jm_getInstance, []), jm_getInstance, [send(fld(this, f_weblisketSession), jm_getUserName, [])]), jm_setDefault, [send(fld(this, f_streetAddress), jm_getId, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "set()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to set Shipping Address"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "set()", l_e]))], []),
            ret(l_error)])], none)]).

