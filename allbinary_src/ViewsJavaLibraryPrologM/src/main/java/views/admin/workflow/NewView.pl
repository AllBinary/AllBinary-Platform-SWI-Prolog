% Generated Code Do Not Modify

jclass('JcNewView', 'JcWorkFlowView', ['JcValidationComponentInterface'], [f_logUtil_NewView = null, f_abeClientInformation_NewView = null], [], 'views.admin.workflow', class).

jmethod('JcNewView', s, jclinit, [],
    [nop,
        do(scall('JcWorkFlowView', jclinit, []))]).

    
jmethod('JcNewView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcNewView', jinit_JcNewView, [l_transformInfoInterface], false))]).

jmethod('JcNewView', i, jinit_JcNewView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcWorkFlowView', jinit_JcWorkFlowView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_NewView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation_NewView), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        local(l_httpTransformInfoInterface, send(this, jm_getTransformInfoInterface, [])),
        set(fld(this, f_workFlowInterface), send(scall('JcNewWorkFlowFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation_NewView), send(send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, []), jm_get, [sf('JcDynamicObjectData', 'NAME')])]))]).

    
jmethod('JcNewView', i, jm_isValid, [],
    [nop,
        try([
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_NewView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcNewView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Please Contact Administrator"])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_NewView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcNewView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNewView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcNewView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcWorkFlowView', jm_getTransformInfoInterface, []))]).

