% Generated Code Do Not Modify

jclass('JcDeleteValidationView', 'JcWorkFlowView', ['JcValidationComponentInterface'], [f_logUtil_DeleteValidationView = null, f_workFlowName = null], [], 'views.admin.workflow', class).

jmethod('JcDeleteValidationView', s, jclinit, [],
    [nop,
        do(scall('JcWorkFlowView', jclinit, []))]).

    
jmethod('JcDeleteValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcDeleteValidationView', jinit_JcDeleteValidationView, [l_transformInfoInterface], false))]).

jmethod('JcDeleteValidationView', i, jinit_JcDeleteValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcWorkFlowView', jinit_JcWorkFlowView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_DeleteValidationView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_workFlowName), send(send(send(this, jm_getPageContext, []), jm_getRequest, []), jm_getParameter, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_NAME)])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_DeleteValidationView), jm_putF, [cat(str("Name: "), str(fld(this, f_workFlowName))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcDeleteValidationView', i, jm_isValid, [],
    [nop,
        try([
            if(eq(fld(this, f_workFlowName), null), [
                ret(false)], []),
            if(eq(send(send(scall('JcWorkFlowEntityFactory', jm_getInstance, []), jm_create2, []), jm_get, [fld(this, f_workFlowName), send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])]), null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_DeleteValidationView), jm_putF, ["WorkFlow does not exist.", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_DeleteValidationView), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcDeleteValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(eq(fld(this, f_workFlowName), null), [
                do(send(l_stringBuffer, jm_append, ["WorkFlow name is invalid<br />"]))], []),
            if(eq(send(send(scall('JcWorkFlowEntityFactory', jm_getInstance, []), jm_create2, []), jm_get, [fld(this, f_workFlowName), send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])]), null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_DeleteValidationView), jm_putF, ["WorkFlow does not exist.", this, "validationInfo()"]))], []),
                do(send(l_stringBuffer, jm_append, ["WorkFlow does not exist<br />"]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_DeleteValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcDeleteValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcDeleteValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcDeleteValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcWorkFlowView', jm_getTransformInfoInterface, []))]).

