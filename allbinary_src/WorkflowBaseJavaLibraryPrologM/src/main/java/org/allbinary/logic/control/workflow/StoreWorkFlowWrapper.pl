% Generated Code Do Not Modify

jclass('JcStoreWorkFlowWrapper', 'JcWorkFlowWrapper', [], [f_logUtil_StoreWorkFlowWrapper = null], [], 'org.allbinary.logic.control.workflow', class).

jmethod('JcStoreWorkFlowWrapper', s, jclinit, [],
    [nop,
        do(scall('JcWorkFlowWrapper', jclinit, []))]).

    
jmethod('JcStoreWorkFlowWrapper', s, jnew, [l_anyType],
    [ret(alloc('JcStoreWorkFlowWrapper', jinit_JcStoreWorkFlowWrapper, [l_anyType], false))]).

jmethod('JcStoreWorkFlowWrapper', i, jinit_JcStoreWorkFlowWrapper, [l_anyType],
    [nop,
        do(nv(this, 'JcWorkFlowWrapper', jinit_JcWorkFlowWrapper, [l_anyType])),
        set(fld(this, f_logUtil_StoreWorkFlowWrapper), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcStoreWorkFlowWrapper', i, jm_getStoreName, [],
    [nop,
        try([
            local(l_helperClass, send(send(this, jm_getWorkFlowObject, []), jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, ["getStoreName", null])),
            local(l_result, send(l_method, jm_invoke, [send(this, jm_getWorkFlowObject, []), null])),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Reflection Exception"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil_StoreWorkFlowWrapper), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "getStoreName()", l_e]))], []),
            throw(new('JcException', [l_error]))])], none)]).

