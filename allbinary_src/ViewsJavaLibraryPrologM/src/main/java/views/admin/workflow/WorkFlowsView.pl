% Generated Code Do Not Modify

jclass('JcWorkFlowsView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_WorkFlowsView = null, f_workFlowsVector = null], [], 'views.admin.workflow', class).

jmethod('JcWorkFlowsView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcWorkFlowsView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcWorkFlowsView', jinit_JcWorkFlowsView, [l_transformInfoInterface], false))]).

jmethod('JcWorkFlowsView', i, jinit_JcWorkFlowsView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_WorkFlowsView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_workFlowsVector), send(send(scall('JcWorkFlowEntityFactory', jm_getInstance, []), jm_create2, []), jm_get, [send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])]))]).

    
jmethod('JcWorkFlowsView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcWorkFlowsView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_WorkFlowsView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcWorkFlowsView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_node, send(l_document, jm_createElement, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_WORKFLOWS)])),
            local(l_size, send(fld(this, f_workFlowsVector), jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_workFlowInterface, send(fld(this, f_workFlowsVector), jm_get, [l_index]))]),
            ret(l_node)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_WorkFlowsView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "toXmlNode()", l_e]))], []),
            ret(null)])], none)]).

