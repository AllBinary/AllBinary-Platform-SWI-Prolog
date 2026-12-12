% Generated Code Do Not Modify

jclass('JcCustomizersView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_CustomizersView = null, f_commonStrings_CustomizersView = null, f_customizersVector = null], [], 'views.admin.customizers', class).

jmethod('JcCustomizersView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcCustomizersView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcCustomizersView', jinit_JcCustomizersView, [l_transformInfoInterface], false))]).

jmethod('JcCustomizersView', i, jinit_JcCustomizersView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_CustomizersView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings_CustomizersView), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_customizersVector), send(scall('JcTransformInfoEntityBuilder', jm_getInstance, []), jm_getNames, [send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])]))]).

    
jmethod('JcCustomizersView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_node, send(l_document, jm_createElement, [sf('JcTransformTemplateCustomizersData', 'NAME')])),
            local(l_unsortedCustomizerViewVector, new('JcBasicArrayListD', [])),
            local(l_size, send(fld(this, f_customizersVector), jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_viewName, send(fld(this, f_customizersVector), jm_get, [l_index])),
                if(and(and(and(cmp(gt, send(l_viewName, jm_indexOf, [sf('JcCustomizerTransformInfoData', 'NAME')]), 0), cmp(gt, send(l_viewName, jm_indexOf, [sf('JcGLOBALS2', 'EDIT')]), 0)), cmp(gt, send(l_viewName, jm_indexOf, [fld(scall('JcBodyData', jm_getInstance, []), f_VIEWNAMEKEY)]), 0)), cmp(gt, send(l_viewName, jm_indexOf, [fld(scall('JcTitleData', jm_getInstance, []), f_VIEWNAMEKEY)]), 0)), [
                    do(send(l_unsortedCustomizerViewVector, jm_add, [l_viewName]))], [])]),
            local(l_objectArray, send(l_unsortedCustomizerViewVector, jm_toArray, [])),
            do(scall('JcArrays', jm_sort, [l_objectArray, new('JcStringComparator', [])])),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_objectArray)), [do(pre(l_index, i, 1))], [
                local(l_viewName, idx(l_objectArray, l_index)),
                local(l_viewNameNode, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcTransformTemplateCustomizerData', 'NAME'), l_viewName, send(scall('JcTransformTemplateCustomizerUtil', jm_getInstance, []), jm_getPageNameHack, [l_viewName, send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])])])),
                do(send(l_node, jm_appendChild, [l_viewNameNode]))]),
            ret(l_node)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_CustomizersView), jm_put, [fld(fld(this, f_commonStrings_CustomizersView), f_FAILURE), this, "toXmlNode", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcCustomizersView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcCustomizersView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_CustomizersView), jm_put, [fld(fld(this, f_commonStrings_CustomizersView), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

