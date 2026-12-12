% Generated Code Do Not Modify

jclass('JcUpdateView', 'JcWorkFlowView', ['JcValidationComponentInterface'], [f_logUtil_UpdateView = null], [], 'views.admin.workflow', class).

jmethod('JcUpdateView', s, jclinit, [],
    [nop,
        do(scall('JcWorkFlowView', jclinit, []))]).

    
jmethod('JcUpdateView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcUpdateView', jinit_JcUpdateView, [l_transformInfoInterface], false))]).

jmethod('JcUpdateView', i, jinit_JcUpdateView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcWorkFlowView', jinit_JcWorkFlowView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_UpdateView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcUpdateView', i, jm_isValid, [],
    [nop,
        try([
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_UpdateView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcUpdateView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_UpdateView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcUpdateView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcUpdateView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcUpdateView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcWorkFlowView', jm_getTransformInfoInterface, []))]).

