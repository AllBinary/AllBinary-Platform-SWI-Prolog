% Generated Code Do Not Modify

jclass('JcRootContextView', 'JcHttpStoreComponentView', ['JcTransformTemplateInterface'], [f_logUtil_RootContextView = null], [], 'views.business.context', class).

jmethod('JcRootContextView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcRootContextView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcRootContextView', jinit_JcRootContextView, [l_transformInfoInterface], false))]).

jmethod('JcRootContextView', i, jinit_JcRootContextView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_RootContextView), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_RootContextView), jm_putF, [cat(str("View Name: "), str(send(l_transformInfoInterface, jm_getName, []))), this, "RootContextView()"]))], [])]).

    
jmethod('JcRootContextView', i, jm_view, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_RootContextView), jm_putF, [cat(str("View Name: "), str(send(send(this, jm_getTransformInfoInterface, []), jm_getName, []))), this, "view()"]))], []),
            local(l_viewName, send(this, jm_getName, [])),
            local(l_componentInterface, send(scall('JcTransformFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), l_viewName, send(this, jm_getTransformInfoInterface, [])])),
            ret(send(l_componentInterface, jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_RootContextView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcRootContextView', i, jm_getName, [],
    [nop,
        try([
            local(l_objectConfig, new('JcNoTemplateTransformInfoObjectConfig', [send(this, jm_getTransformInfoInterface, []), send(send(send(this, jm_getTransformInfoInterface, []), jm_getObjectConfigInterface, []), jm_toXmlDoc, [])])),
            local(l_componentsVector, send(l_objectConfig, jm_getTransforms, [])),
            if(eq(send(l_componentsVector, jm_size, []), 0), [
                throw(new('JcException', ["Template View Not Set - No Components"]))], []),
            if(cmp(gt, send(l_componentsVector, jm_size, []), 1), [
                throw(new('JcException', [cat(str("To Many Root Template Views: "), str(send(l_componentsVector, jm_size, [])))]))], []),
            local(l_transformInfoInterface, send(l_componentsVector, jm_get, [0])),
            local(l_viewName, send(l_transformInfoInterface, jm_getName, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_RootContextView), jm_putF, [cat(str("Root Template With View Name: "), str(l_viewName)), this, "getName()"]))], []),
            if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_viewName]), [
                throw(new('JcException', ["Template View Not Set - No View Name"]))], []),
            ret(l_viewName)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_RootContextView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getName()", l_e]))], []),
            throw(l_e)])], none)]).

