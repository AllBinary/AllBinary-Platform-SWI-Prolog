% Generated Code Do Not Modify

jclass('JcBillingAddressHelper', 'JcTable', [], [f_logUtil = null, f_stringUtil = null, f_weblisketSession = null, f_request = null, f_userName = null, f_streetAddress = null, f_portion = null], [], 'admin.taghelpers', class).

jmethod('JcBillingAddressHelper', s, jclinit, [],
    [nop,
        do(scall('JcTable', jclinit, []))]).

    
jmethod('JcBillingAddressHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcBillingAddressHelper', jinit_JcBillingAddressHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcBillingAddressHelper', i, jinit_JcBillingAddressHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTable', jinit_JcTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
        set(fld(this, f_weblisketSession), new('JcWeblisketSession', [l_hashMap, l_pageContext])),
        set(fld(this, f_portion), new('JcPortion', [l_hashMap])),
        do(send(this, jm_getAddressForm, []))]).

    
jmethod('JcBillingAddressHelper', i, jm_getAddressForm, [],
    [nop,
        set(fld(this, f_userName), send(fld(this, f_request), jm_getParameter, [sf('JcUserData', 'USERNAME')])),
        if(eq(fld(this, f_userName), null), [
            set(fld(this, f_userName), send(fld(this, f_request), jm_getParameter, [sf('JcWeblisketSessionData', 'REMOVABLEUSERNAME')]))], []),
        set(fld(this, f_streetAddress), new('JcStreetAddress', [fld(this, f_request)]))]).

    
jmethod('JcBillingAddressHelper', i, jm_drop, [],
    [nop,
        try([
            local(l_success, send(new('JcBillingAddressesEntity', [fld(fld(this, f_stringUtil), f_EMPTY_STRING)]), jm_drop, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, fld(fld(this, f_commonStrings), f_DROP)]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to drop Admin table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_DROP), l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBillingAddressHelper', i, jm_create, [],
    [nop,
        try([
            local(l_success, send(new('JcBillingAddressesEntity', [fld(fld(this, f_stringUtil), f_EMPTY_STRING)]), jm_createTable, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "create()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to create user table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "create()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBillingAddressHelper', i, jm_restore, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_billingAddressesEntity, new('JcBillingAddressesEntity', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_restoreTable, [l_billingAddressesEntity, fld(this, f_portion)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "restore()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to restore backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "restore()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBillingAddressHelper', i, jm_backup, [],
    [nop,
        try([
            local(l_success, "Backup Successful"),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_backupTable, [new('JcBillingAddressesEntity', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "backup()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to make backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "backup()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBillingAddressHelper', i, jm_insert, [],
    [nop,
        try([
            local(l_success, "Successfully Added Billing Address"),
            do(send(send(scall('JcBillingAddressesEntityFactory', jm_getInstance, []), jm_getInstance, [send(fld(this, f_weblisketSession), jm_getUserName, [])]), jm_add, [fld(this, f_streetAddress)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "add()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to add Billing Address"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "add()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBillingAddressHelper', i, jm_update, [],
    [nop,
        try([
            local(l_success, "Successfully Updated Billing Address"),
            do(send(send(scall('JcBillingAddressesEntityFactory', jm_getInstance, []), jm_getInstance, [send(fld(this, f_weblisketSession), jm_getUserName, [])]), jm_update, [fld(this, f_streetAddress)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Successfull update of a user Billing Address table", this, "update()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed update of a User Billing Address Table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBillingAddressHelper', i, jm_setToShippingAddress, [],
    [nop,
        try([
            local(l_shippingAddressesEntityFactory, scall('JcShippingAddressesEntityFactory', jm_getInstance, [])),
            local(l_streetAddress, send(send(l_shippingAddressesEntityFactory, jm_getInstance, [send(fld(this, f_weblisketSession), jm_getUserName, [])]), jm_getDefault, [])),
            if(ne(l_streetAddress, null), [
                do(send(send(l_shippingAddressesEntityFactory, jm_getInstance, [send(fld(this, f_weblisketSession), jm_getUserName, [])]), jm_add, [l_streetAddress]))], [
                ret("No Shipping Address")]),
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))], [c(['JcException'], l_e, [
            local(l_error, "Failed to Set Billing address to Shipping Address"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setToShippingAddress()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBillingAddressHelper', i, jm_delete, [],
    [nop,
        try([
            local(l_success, "Successfully Removed Billing Address"),
            do(send(send(scall('JcBillingAddressesEntityFactory', jm_getInstance, []), jm_getInstance, [send(fld(this, f_weblisketSession), jm_getUserName, [])]), jm_remove, [send(fld(this, f_streetAddress), jm_getId, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "delete()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to remove Billing Address"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "delete()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBillingAddressHelper', i, jm_set, [],
    [nop,
        try([
            local(l_success, "Successfully Set Billing Address"),
            do(send(send(scall('JcBillingAddressesEntityFactory', jm_getInstance, []), jm_getInstance, [send(fld(this, f_weblisketSession), jm_getUserName, [])]), jm_setDefault, [send(fld(this, f_streetAddress), jm_getId, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "set()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to set billing Address"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "set()", l_e]))], []),
            ret(l_error)])], none)]).

