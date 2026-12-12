% Generated Code Do Not Modify

jclass('JcWorkflowsValidationView', 'JcWorkFlowsView', ['JcValidationComponentInterface'], [f_logUtil_WorkflowsValidationView = null], [], 'views.admin.workflow', class).

jmethod('JcWorkflowsValidationView', s, jclinit, [],
    [nop,
        do(scall('JcWorkFlowsView', jclinit, []))]).

    
jmethod('JcWorkflowsValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcWorkflowsValidationView', jinit_JcWorkflowsValidationView, [l_transformInfoInterface], false))]).

jmethod('JcWorkflowsValidationView', i, jinit_JcWorkflowsValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcWorkFlowsView', jinit_JcWorkFlowsView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_WorkflowsValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcWorkflowsValidationView', i, jm_isValid, [],
    [nop,
        try([
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_WorkflowsValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcWorkflowsValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Please Contact Administrator"])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_WorkflowsValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcWorkflowsValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcWorkflowsValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcWorkflowsValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcWorkFlowsView', jm_getTransformInfoInterface, []))]).

