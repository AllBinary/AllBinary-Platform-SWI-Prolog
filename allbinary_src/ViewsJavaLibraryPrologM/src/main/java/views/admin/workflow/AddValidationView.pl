% Generated Code Do Not Modify

jclass('JcAddValidationView', 'JcWorkFlowView', ['JcValidationComponentInterface'], [f_logUtil_AddValidationView = null, f_abeClientInformation_AddValidationView = null], [], 'views.admin.workflow', class).

jmethod('JcAddValidationView', s, jclinit, [],
    [nop,
        do(scall('JcWorkFlowView', jclinit, []))]).

    
jmethod('JcAddValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcAddValidationView', jinit_JcAddValidationView, [l_transformInfoInterface], false))]).

jmethod('JcAddValidationView', i, jinit_JcAddValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcWorkFlowView', jinit_JcWorkFlowView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_AddValidationView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation_AddValidationView), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        set(fld(this, f_workFlowInterface), send(scall('JcNewWorkFlowFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation_AddValidationView), send(this, jm_getPropertiesHashMap, []), send(this, jm_getPageContext, [])]))]).

    
jmethod('JcAddValidationView', i, jm_isValid, [],
    [nop,
        try([
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_AddValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAddValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(ne(send(send(scall('JcWorkFlowEntityFactory', jm_getInstance, []), jm_create2, []), jm_get, [send(fld(this, f_workFlowInterface), jm_getName, []), send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])]), null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_AddValidationView), jm_putF, ["Workflow already exist", this, "validationInfo()"]))], []),
                do(send(l_stringBuffer, jm_append, ["The WorkFlow name you selected is already in use.<br/>  Please select another Name.<br />"]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_AddValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcAddValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcAddValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcAddValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcWorkFlowView', jm_getTransformInfoInterface, []))]).

