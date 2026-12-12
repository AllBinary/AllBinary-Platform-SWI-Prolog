% Generated Code Do Not Modify

jclass('JcAdminConfigurationRequestHelper', 'JcModifyTable', [], [f_logUtil = null, f_request = null], [], 'admin.taghelpers', class).

jmethod('JcAdminConfigurationRequestHelper', s, jclinit, [],
    [nop,
        do(scall('JcModifyTable', jclinit, []))]).

    
jmethod('JcAdminConfigurationRequestHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcAdminConfigurationRequestHelper', jinit_JcAdminConfigurationRequestHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcAdminConfigurationRequestHelper', i, jinit_JcAdminConfigurationRequestHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcModifyTable', jinit_JcModifyTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_CONSTRUCTOR), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        set(fld(this, f_request), send(l_pageContext, jm_getRequest, []))]).

    
jmethod('JcAdminConfigurationRequestHelper', i, jm_insert, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "insert()"]))], []),
            local(l_success, "Successfully inserted AdminConfiguration"),
            local(l_adminConfigurationInterface, new('JcAdminConfiguration', [fld(this, f_request)])),
            do(send(l_adminConfigurationInterface, jm_write, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "insert()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to created AdminConfiguration"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "insert()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcAdminConfigurationRequestHelper', i, jm_delete, [],
    [nop,
        try([
            local(l_success, "Successfully deleted AdminConfiguration"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "delete()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to delete"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "delete()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcAdminConfigurationRequestHelper', i, jm_update, [],
    [nop,
        try([
            local(l_success, "Updated AdminConfiguration Successful"),
            local(l_adminConfigurationInterface, new('JcAdminConfiguration', [fld(this, f_request)])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "update()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to update"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(l_error)])], none)]).

