% Generated Code Do Not Modify

jclass('JcWorkFlowWrapper', 'JObject', ['JcWorkFlowInterface'], [f_logUtil = null, f_commonStrings = null, f_anyType = null], [], 'org.allbinary.logic.control.workflow', class).

jmethod('JcWorkFlowWrapper', s, jclinit, [],
    [nop]).

    
jmethod('JcWorkFlowWrapper', s, jnew, [l_anyType],
    [ret(alloc('JcWorkFlowWrapper', jinit_JcWorkFlowWrapper, [l_anyType], false))]).

jmethod('JcWorkFlowWrapper', i, jinit_JcWorkFlowWrapper, [l_anyType],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_anyType), l_anyType)]).

    
jmethod('JcWorkFlowWrapper', i, jm_getWorkFlowObject, [],
    [nop,
        ret(fld(this, f_anyType))]).

    
jmethod('JcWorkFlowWrapper', i, jm_getName, [],
    [nop,
        try([
            local(l_helperClass, send(fld(this, f_anyType), jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, ["getName", null])),
            local(l_result, send(l_method, jm_invoke, [fld(this, f_anyType), null])),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Reflection Exception"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getName()", l_e]))], []),
            throw(new('JcException', [l_error]))])], none)]).

    
jmethod('JcWorkFlowWrapper', i, jm_getStoreName, [],
    [nop,
        try([
            local(l_helperClass, send(fld(this, f_anyType), jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, ["getStoreName", null])),
            local(l_result, send(l_method, jm_invoke, [fld(this, f_anyType), null])),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Reflection Exception"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getStoreName()", l_e]))], []),
            throw(new('JcException', [l_error]))])], none)]).

    
jmethod('JcWorkFlowWrapper', i, jm_process, [],
    [nop,
        try([
            local(l_helperClass, send(fld(this, f_anyType), jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, [fld(fld(this, f_commonStrings), f_PROCESS), null])),
            local(l_result, send(l_method, jm_invoke, [fld(this, f_anyType), null])),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Reflection Exception"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))], []),
            throw(new('JcException', [l_error]))])], none)]).

