% Generated Code Do Not Modify

jclass('JcEditValidationView', 'JcWorkFlowView', ['JcValidationComponentInterface'], [f_logUtil_EditValidationView = null, f_workFlowName = null], [], 'views.admin.workflow', class).

jmethod('JcEditValidationView', s, jclinit, [],
    [nop,
        do(scall('JcWorkFlowView', jclinit, []))]).

    
jmethod('JcEditValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcEditValidationView', jinit_JcEditValidationView, [l_transformInfoInterface], false))]).

jmethod('JcEditValidationView', i, jinit_JcEditValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcWorkFlowView', jinit_JcWorkFlowView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_EditValidationView), scall('JcLogUtil', jm_getInstance, [])),
        local(l_httpTransformInfoInterface, send(this, jm_getTransformInfoInterface, [])),
        set(fld(this, f_workFlowName), send(send(send(l_httpTransformInfoInterface, jm_getPageContext, []), jm_getRequest, []), jm_getParameter, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_NAME)]))]).

    
jmethod('JcEditValidationView', i, jm_isValid, [],
    [nop,
        try([
            if(eq(fld(this, f_workFlowName), null), [
                ret(false)], []),
            if(eq(send(send(scall('JcWorkFlowEntityFactory', jm_getInstance, []), jm_create2, []), jm_get, [fld(this, f_workFlowName), send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])]), null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_EditValidationView), jm_putF, ["WorkFlow does not exist.", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditValidationView), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcEditValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(eq(fld(this, f_workFlowName), null), [
                do(send(l_stringBuffer, jm_append, ["WorkFlow name is invalid<br />"]))], []),
            if(eq(send(send(scall('JcWorkFlowEntityFactory', jm_getInstance, []), jm_create2, []), jm_get, [fld(this, f_workFlowName), send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])]), null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_EditValidationView), jm_putF, ["WorkFlow does not exist.", this, "validationInfo()"]))], []),
                do(send(l_stringBuffer, jm_append, ["WorkFlow does not exist<br />"]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcEditValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcEditValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcEditValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcWorkFlowView', jm_getTransformInfoInterface, []))]).

