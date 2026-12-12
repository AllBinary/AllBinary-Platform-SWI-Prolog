% Generated Code Do Not Modify

jclass('JcOverrideObjectConfigRootContextView', 'JcHttpStoreComponentView', [], [f_logUtil_OverrideObjectConfigRootContextView = null], [], 'views.business.context', class).

jmethod('JcOverrideObjectConfigRootContextView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcOverrideObjectConfigRootContextView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcOverrideObjectConfigRootContextView', jinit_JcOverrideObjectConfigRootContextView, [l_transformInfoInterface], false))]).

jmethod('JcOverrideObjectConfigRootContextView', i, jinit_JcOverrideObjectConfigRootContextView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_OverrideObjectConfigRootContextView), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_OverrideObjectConfigRootContextView), jm_putF, [cat(str("View Name: "), str(send(l_transformInfoInterface, jm_getName, []))), this, "OverrideObjectRootContextView()"]))], [])]).

    
jmethod('JcOverrideObjectConfigRootContextView', i, jm_view, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_OverrideObjectConfigRootContextView), jm_putF, [cat(str("View Name: "), str(send(send(this, jm_getTransformInfoInterface, []), jm_getName, []))), this, "view()"]))], []),
            local(l_rootTransformInfoInterface, new('JcTransformInfoHttp', [send(this, jm_getTransformInfoInterface, [])])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
            local(l_nameStart, send(l_stringBuffer, jm_toString, [])),
            if(cmp(gt, send(send(send(this, jm_getTransformInfoInterface, []), jm_getName, []), jm_indexOf, [sf('JcGeneratorTransformInfoData', 'NAME')]), 0), [
                do(send(l_rootTransformInfoInterface, jm_setName, [cat(str(l_nameStart), str(sf('JcGeneratorTransformInfoData', 'NAME')))]))], [
                if(cmp(gt, send(send(send(this, jm_getTransformInfoInterface, []), jm_getName, []), jm_indexOf, [sf('JcRootTransformInfoData', 'NAME')]), 0), [
                do(send(l_rootTransformInfoInterface, jm_setName, [cat(str(l_nameStart), str(sf('JcRootTransformInfoData', 'NAME')))]))], [
                throw(new('JcException', ["Override Currently Not Supported"]))])]),
            local(l_overrideObjectConfigDocument, send(send(send(this, jm_getTransformInfoInterface, []), jm_getObjectConfigInterface, []), jm_toXmlDoc, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_OverrideObjectConfigRootContextView), jm_putF, [cat(str("Retrieved OverrideObjectConfig: "), str(scall('JcXmlDocumentHelper', jm_toString, [l_overrideObjectConfigDocument]))), this, "view()"]))], []),
            local(l_transformFactory, scall('JcTransformFactory', jm_getInstance, [])),
            local(l_rootComponentInterface, send(l_transformFactory, jm_getInstance, [fld(this, f_abeClientInformation), send(l_rootTransformInfoInterface, jm_getName, []), l_rootTransformInfoInterface])),
            local(l_transformTemplateInterface, l_rootComponentInterface),
            local(l_componentInterface, send(l_transformFactory, jm_getInstance, [fld(this, f_abeClientInformation), send(l_transformTemplateInterface, jm_getName, []), send(l_rootComponentInterface, jm_getTransformInfoInterface, [])])),
            local(l_transformInfoObjectConfigInterface, send(scall('JcTransformInfoObjectConfigAndManipulatorFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), send(l_componentInterface, jm_getTransformInfoInterface, []), l_overrideObjectConfigDocument])),
            do(send(send(l_componentInterface, jm_getTransformInfoInterface, []), jm_setObjectConfigInterface, [l_transformInfoObjectConfigInterface])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_OverrideObjectConfigRootContextView), jm_putF, [cat(str("Set OverrideObjectConfig: "), str(send(send(send(l_componentInterface, jm_getTransformInfoInterface, []), jm_getObjectConfigInterface, []), jm_toString, []))), this, "view()"]))], []),
            ret(send(l_componentInterface, jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_OverrideObjectConfigRootContextView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

