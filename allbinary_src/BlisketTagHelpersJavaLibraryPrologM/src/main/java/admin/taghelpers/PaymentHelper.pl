% Generated Code Do Not Modify

jclass('JcPaymentHelper', 'JcTable', [], [f_logUtil = null, f_weblisketSession = null, f_request = null, f_value = null, f_portion = null], [], 'admin.taghelpers', class).

jmethod('JcPaymentHelper', s, jclinit, [],
    [nop,
        do(scall('JcTable', jclinit, []))]).

    
jmethod('JcPaymentHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcPaymentHelper', jinit_JcPaymentHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcPaymentHelper', i, jinit_JcPaymentHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTable', jinit_JcTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, [])),
        set(fld(this, f_weblisketSession), new('JcWeblisketSession', [l_hashMap, l_pageContext])),
        set(fld(this, f_portion), new('JcPortion', [l_hashMap])),
        do(send(this, jm_getFormData, []))]).

    
jmethod('JcPaymentHelper', i, jm_getFormData, [],
    [nop,
        set(fld(this, f_value), send(fld(this, f_request), jm_getParameter, ["VALUE"]))]).

    
jmethod('JcPaymentHelper', i, jm_insert, [],
    [nop,
        try([
            local(l_success, "Successfully Added Payment"),
            local(l_paymentEntity, send(scall('JcPaymentEntityFactory', jm_getInstance, []), jm_getPaymentEntityInstance, [])),
            local(l_paymentInterface, scall('JcPaymentFactory', jm_getInstance, [fld(this, f_request)])),
            do(send(l_paymentEntity, jm_add, [send(fld(this, f_weblisketSession), jm_getUserName, []), l_paymentInterface])),
            do(send(l_paymentEntity, jm_setDefault, [send(fld(this, f_weblisketSession), jm_getUserName, []), send(l_paymentEntity, jm_getLastId, [send(fld(this, f_weblisketSession), jm_getUserName, [])])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "addPayment()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to add Payment"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "addPayment()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcPaymentHelper', i, jm_select, [],
    [nop,
        try([
            local(l_success, "Successfully Selected Payment"),
            local(l_paymentEntity, send(scall('JcPaymentEntityFactory', jm_getInstance, []), jm_getPaymentEntityInstance, [])),
            do(send(l_paymentEntity, jm_setDefault, [send(fld(this, f_weblisketSession), jm_getUserName, []), fld(this, f_value)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "selectPayment()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to select Payment"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "selectPayment()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcPaymentHelper', i, jm_delete, [],
    [nop,
        try([
            local(l_success, "Successfully Removed Payment"),
            local(l_paymentEntity, send(scall('JcPaymentEntityFactory', jm_getInstance, []), jm_getPaymentEntityInstance, [])),
            do(send(l_paymentEntity, jm_remove, [send(fld(this, f_weblisketSession), jm_getUserName, []), fld(this, f_value)])),
            local(l_paymentInterface, send(l_paymentEntity, jm_getDefault, [send(fld(this, f_weblisketSession), jm_getUserName, [])])),
            if(eq(l_paymentInterface, null), [
                do(send(l_paymentEntity, jm_setDefault, [send(fld(this, f_weblisketSession), jm_getUserName, []), send(l_paymentEntity, jm_getLastId, [send(fld(this, f_weblisketSession), jm_getUserName, [])])]))], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "removePayment()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to remove Payment"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "removePayment()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcPaymentHelper', i, jm_drop, [],
    [nop,
        try([
            local(l_paymentEntity, send(scall('JcPaymentEntityFactory', jm_getInstance, []), jm_getPaymentEntityInstance, [])),
            local(l_success, send(l_paymentEntity, jm_dropTable, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, fld(fld(this, f_commonStrings), f_DROP)]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to drop Admin table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_DROP), l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcPaymentHelper', i, jm_create, [],
    [nop,
        try([
            local(l_paymentEntity, send(scall('JcPaymentEntityFactory', jm_getInstance, []), jm_getPaymentEntityInstance, [])),
            local(l_success, send(l_paymentEntity, jm_createTable, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "create()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to create user table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "create()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcPaymentHelper', i, jm_restore, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_restoreTable, [send(scall('JcPaymentEntityFactory', jm_getInstance, []), jm_getPaymentEntityInstance, []), fld(this, f_portion)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "restore()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to restore backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "restore()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcPaymentHelper', i, jm_backup, [],
    [nop,
        try([
            local(l_success, "Backup Successful"),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_backupTable, [send(scall('JcPaymentEntityFactory', jm_getInstance, []), jm_getPaymentEntityInstance, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "backup()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to make backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "backup()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcPaymentHelper', i, jm_update, [],
    [nop,
        ret(fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED))]).

