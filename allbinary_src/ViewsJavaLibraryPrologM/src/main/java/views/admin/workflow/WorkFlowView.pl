% Generated Code Do Not Modify

jclass('JcWorkFlowView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_WorkFlowView = null, f_workFlowInterface = null], [], 'views.admin.workflow', class).

jmethod('JcWorkFlowView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcWorkFlowView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcWorkFlowView', jinit_JcWorkFlowView, [l_transformInfoInterface], false))]).

jmethod('JcWorkFlowView', i, jinit_JcWorkFlowView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_WorkFlowView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcWorkFlowView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            ret(null)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_WorkFlowView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "toXmlNode()", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcWorkFlowView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcWorkFlowView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_WorkFlowView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

