% Generated Code Do Not Modify

jclass('JcPaymentGatewayHelper', 'JcBasicTable', [], [f_logUtil = null, f_weblisketSession = null, f_httpServletRequest = null, f_portion = null], [], 'admin.taghelpers', class).

jmethod('JcPaymentGatewayHelper', s, jclinit, [],
    [nop,
        do(scall('JcBasicTable', jclinit, []))]).

    
jmethod('JcPaymentGatewayHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcPaymentGatewayHelper', jinit_JcPaymentGatewayHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcPaymentGatewayHelper', i, jinit_JcPaymentGatewayHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcBasicTable', jinit_JcBasicTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        try([
            set(fld(this, f_weblisketSession), new('JcWeblisketSession', [l_hashMap, l_pageContext])),
            set(fld(this, f_httpServletRequest), send(l_pageContext, jm_getRequest, [])),
            set(fld(this, f_portion), new('JcPortion', [l_hashMap]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PAYMENTERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcPaymentGatewayHelper', i, jm_insert, [],
    [nop,
        try([
            local(l_paymentGatewayInterface, send(new('JcPaymentGatewayInterfaceFactory', []), jm_getInstance, [fld(this, f_httpServletRequest)])),
            do(send(l_paymentGatewayInterface, jm_setStoreName, [send(fld(this, f_weblisketSession), jm_getStoreName, [])])),
            do(send(scall('JcPaymentGatewayEntityFactory', jm_getInstance, []), jm_add, [l_paymentGatewayInterface])),
            local(l_success, "Successfully Added New Payment Gateway"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "insert()"]))], []),
            ret(cat(str(l_success), str("<br/>")))], [c(['JcException'], l_e, [
            local(l_error, "Failed to add"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "add()", l_e]))], []),
            ret(cat(str(cat(str(cat(str(cat(str(l_error), str("<br>"))), str("Exception: "))), str(l_e))), str("<br>")))])], none)]).

    
jmethod('JcPaymentGatewayHelper', i, jm_update, [],
    [nop,
        try([
            local(l_paymentGatewayInterface, send(new('JcPaymentGatewayInterfaceFactory', []), jm_getInstance, [fld(this, f_httpServletRequest)])),
            do(send(l_paymentGatewayInterface, jm_setStoreName, [send(fld(this, f_weblisketSession), jm_getStoreName, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Gateway Name: "])),
                do(send(l_stringBuffer, jm_append, [send(l_paymentGatewayInterface, jm_getName, [])])),
                do(send(l_stringBuffer, jm_append, [" HashMap="])),
                do(send(l_stringBuffer, jm_append, [send(send(l_paymentGatewayInterface, jm_toHashMap, [true]), jm_toString, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "update()"]))], []),
            do(send(scall('JcPaymentGatewayEntityFactory', jm_getInstance, []), jm_update, [l_paymentGatewayInterface])),
            local(l_success, "Successfully Updated Payment Gateway information"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "update()"]))], []),
            ret(cat(str(l_success), str("<br/>")))], [c(['JcException'], l_e, [
            local(l_error, "Failed to update payment gateway information"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(cat(str(cat(str(cat(str(cat(str(l_error), str("<br/>"))), str("Exception: "))), str(l_e))), str("<br/>")))])], none)]).

    
jmethod('JcPaymentGatewayHelper', i, jm_delete, [],
    [nop,
        try([
            local(l_paymentGatewayInterface, send(new('JcPaymentGatewayInterfaceFactory', []), jm_getInstance, [fld(this, f_httpServletRequest)])),
            do(send(l_paymentGatewayInterface, jm_setStoreName, [send(fld(this, f_weblisketSession), jm_getStoreName, [])])),
            local(l_storeName, send(l_paymentGatewayInterface, jm_getStoreName, [])),
            local(l_gatewayName, send(l_paymentGatewayInterface, jm_getName, [])),
            do(send(scall('JcPaymentGatewayEntityFactory', jm_getInstance, []), jm_remove, [l_storeName, send(scall('JcBasicPaymentTypeUtil', jm_getInstance, []), jm_get, [l_gatewayName])])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Successfully Removed payment gateway where store name="])),
            do(send(l_stringBuffer, jm_append, [l_storeName])),
            do(send(l_stringBuffer, jm_append, [" and gateway name="])),
            do(send(l_stringBuffer, jm_append, [l_gatewayName])),
            local(l_success, send(l_stringBuffer, jm_toString, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "delete()"]))], []),
            ret(cat(str(l_success), str("<br/>")))], [c(['JcException'], l_e, [
            local(l_error, "Failed to remove payment gateway from table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "remove()", l_e]))], []),
            ret(cat(str(cat(str(cat(str(cat(str(l_error), str("<br/>"))), str("Exception: "))), str(l_e))), str("<br>")))])], none)]).

    
jmethod('JcPaymentGatewayHelper', i, jm_drop, [],
    [nop,
        try([
            local(l_success, send(scall('JcPaymentGatewayEntityFactory', jm_getInstance, []), jm_dropTable, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, fld(fld(this, f_commonStrings), f_DROP)]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to drop payment transaction result table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_DROP), l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcPaymentGatewayHelper', i, jm_create, [],
    [nop,
        try([
            local(l_success, send(scall('JcPaymentGatewayEntityFactory', jm_getInstance, []), jm_createTable, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "create()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to create payment transaction result table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "create()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcPaymentGatewayHelper', i, jm_restore, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_restoreTable, [scall('JcPaymentGatewayEntityFactory', jm_getInstance, []), fld(this, f_portion)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "restore()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to restore backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "restore()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcPaymentGatewayHelper', i, jm_backup, [],
    [nop,
        try([
            local(l_success, "Restore Successful"),
            local(l_result, send(scall('JcAbSqlTableUtil', jm_getInstance, []), jm_backupTable, [scall('JcPaymentGatewayEntityFactory', jm_getInstance, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "backup()"]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to make backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "backup()", l_e]))], []),
            ret(l_error)])], none)]).

