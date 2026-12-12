% Generated Code Do Not Modify

jclass('JcBasicWorkFlow', 'JObject', ['JcWorkFlowInterface'], [f_logUtil = null, f_commonStrings = null, f_abeClientInformation = null, f_validationDomNodeInterface = null, f_propertiesHashMap = null, f_pageContext = null], [], 'workflows.template.data', class).

jmethod('JcBasicWorkFlow', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicWorkFlow', s, jnew, [l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcBasicWorkFlow', jinit_JcBasicWorkFlow, [l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcBasicWorkFlow', i, jinit_JcBasicWorkFlow, [l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_WORKFLOW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Properties: "), str(send(l_propertiesHashMap, jm_toString, []))), this, "BasicWorkFlow()"]))], []),
        set(fld(this, f_propertiesHashMap), l_propertiesHashMap),
        set(fld(this, f_pageContext), l_pageContext),
        set(fld(this, f_validationDomNodeInterface), send(scall('JcTransformFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), l_propertiesHashMap, l_pageContext]))]).

    
jmethod('JcBasicWorkFlow', i, jm_getName, [],
    [nop,
        ret(send(send(this, jm_getPropertiesHashMap, []), jm_get, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_NAME)]))]).

    
jmethod('JcBasicWorkFlow', i, jm_getPropertiesHashMap, [],
    [nop,
        ret(fld(this, f_propertiesHashMap))]).

    
jmethod('JcBasicWorkFlow', i, jm_getPageContext, [],
    [nop,
        ret(fld(this, f_pageContext))]).

    
jmethod('JcBasicWorkFlow', i, jm_process, [],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_WORKFLOW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_PROCESS)]))], []),
        if(send(send(fld(this, f_validationDomNodeInterface), jm_isValid, []), jm_booleanValue, []), [
            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [send(fld(this, f_validationDomNodeInterface), jm_view, [])])),
            ret(sf('JcTagSupport', 'EVAL_BODY_INCLUDE'))], [
            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [send(fld(this, f_validationDomNodeInterface), jm_validationInfo, [])])),
            ret(sf('JcTagSupport', 'SKIP_BODY'))])]).

