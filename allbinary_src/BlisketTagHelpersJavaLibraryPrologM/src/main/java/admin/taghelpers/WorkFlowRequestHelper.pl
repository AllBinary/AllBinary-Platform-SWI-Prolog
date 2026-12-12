% Generated Code Do Not Modify

jclass('JcWorkFlowRequestHelper', 'JcModifyTable', [], [f_logUtil = null, f_abeClientInformation = null, f_workFlowInterface = null], [], 'admin.taghelpers', class).

jmethod('JcWorkFlowRequestHelper', s, jclinit, [],
    [nop,
        do(scall('JcModifyTable', jclinit, []))]).

    
jmethod('JcWorkFlowRequestHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcWorkFlowRequestHelper', jinit_JcWorkFlowRequestHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcWorkFlowRequestHelper', i, jinit_JcWorkFlowRequestHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcModifyTable', jinit_JcModifyTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        set(fld(this, f_workFlowInterface), send(scall('JcNewWorkFlowFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), l_hashMap, l_pageContext]))]).

    
jmethod('JcWorkFlowRequestHelper', i, jm_delete, [],
    [nop,
        try([
            local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
            do(send(send(scall('JcWorkFlowEntityFactory', jm_getInstance, []), jm_create2, []), jm_delete, [send(fld(this, f_workFlowInterface), jm_getName, []), fld(l_stringUtil, f_EMPTY_STRING)])),
            local(l_success, cat(str(cat(str(cat(str(cat(str("Successfully Removed the workflow with "), str(fld(scall('JcWorkFlowData', jm_getInstance, []), f_NAME)))), str("= "))), str(send(fld(this, f_workFlowInterface), jm_getName, [])))), str(" from "))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "delete()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            try([
                local(l_error, cat(str(cat(str(cat(str(cat(str("Failed to remove workflow with "), str(fld(scall('JcWorkFlowData', jm_getInstance, []), f_NAME)))), str("= "))), str(send(fld(this, f_workFlowInterface), jm_getName, [])))), str(" from "))),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                    do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "delete()", l_e]))], []),
                throw(new('JcException', [l_e]))], [c(['JcException'], l_e2, [
                local(l_error, "Failed to get data from workflowinterface to set error string"),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                    do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "delete()", l_e2]))], []),
                ret(l_error)])], none)])], none)]).

    
jmethod('JcWorkFlowRequestHelper', i, jm_insert, [],
    [nop,
        try([
            local(l_success, "New User Successfully added to the Users Table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "add()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to add User"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "add()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcWorkFlowRequestHelper', i, jm_update, [],
    [nop,
        try([
            local(l_success, "Updated WorkFlow Successfully"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "update()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to update WorkFlow"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(l_error)])], none)]).

