% Generated Code Do Not Modify

jclass('JcBasicWorkFlowTag', 'JcStoreWorkFlowTag', [], [f_logUtil_BasicWorkFlowTag = null], [], 'tags.workflow.processing.basic', class).

jmethod('JcBasicWorkFlowTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreWorkFlowTag', jclinit, []))]).

    
jmethod('JcBasicWorkFlowTag', s, jnew, [],
    [ret(alloc('JcBasicWorkFlowTag', jinit_JcBasicWorkFlowTag, [], false))]).

jmethod('JcBasicWorkFlowTag', i, jinit_JcBasicWorkFlowTag, [],
    [nop,
        do(nv(this, 'JcStoreWorkFlowTag', jinit_JcStoreWorkFlowTag, [])),
        set(fld(this, f_logUtil_BasicWorkFlowTag), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
            do(send(fld(this, f_logUtil_BasicWorkFlowTag), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcBasicWorkFlowTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                do(send(fld(this, f_logUtil_BasicWorkFlowTag), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
            do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [sf('JcDynamicObjectData', 'NAME'), "workflows.template.data.BasicStoreWorkFlow"])),
            ret(sup(this, 'JcStoreWorkFlowTag', jm_doStartTag, []))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreWorkFlowTag', 'SKIP_BODY'))])], none)]).

