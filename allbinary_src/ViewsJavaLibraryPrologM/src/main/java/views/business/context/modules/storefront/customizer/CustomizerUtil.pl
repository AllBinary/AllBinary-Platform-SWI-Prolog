% Generated Code Do Not Modify

jclass('JcCustomizerUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'views.business.context.modules.storefront.customizer', class).

jmethod('JcCustomizerUtil', s, jclinit, [],
    [nop,
        set(sf('JcCustomizerUtil', 'instance'), new('JcCustomizerUtil', []))]).

    
jmethod('JcCustomizerUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCustomizerUtil', 'instance'))]).

    
jmethod('JcCustomizerUtil', s, jnew, [],
    [ret(alloc('JcCustomizerUtil', jinit_JcCustomizerUtil, [], false))]).

jmethod('JcCustomizerUtil', i, jinit_JcCustomizerUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCustomizerUtil', i, jm_getTransformInfoInterfaceToCustomize, [l_customizerTransformInfoInterface, l_transformInfoInterface],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("View Name: "), str(send(l_customizerTransformInfoInterface, jm_getName, []))), this, "getTransformInfoInterfaceToCustomize()"]))], []),
        local(l_transformInfoEntityInterface, scall('JcTransformInfoEntityBuilder', jm_getInstance, [])),
        local(l_viewName, send(l_transformInfoInterface, jm_getName, [])),
        local(l_httpTransformInfoInterface, l_customizerTransformInfoInterface),
        local(l_customizedTransformInfoInterface, send(l_transformInfoEntityInterface, jm_get, [l_viewName, send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, []), send(l_httpTransformInfoInterface, jm_getPageContext, [])])),
        ret(l_customizedTransformInfoInterface)]).

    
jmethod('JcCustomizerUtil', i, jm_getTransformInfoObjectConfigComponentNodesToCustomize, [l_customizerTransformInfoInterface, l_transformInfoInterface],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("View Name: "), str(send(l_customizerTransformInfoInterface, jm_getName, []))), this, "getTransformInfoObjectConfigComponentNodesToCustomize()"]))], []),
        local(l_transformInfoEntityInterface, scall('JcTransformInfoEntityBuilder', jm_getInstance, [])),
        local(l_viewName, send(l_transformInfoInterface, jm_getName, [])),
        local(l_httpTransformInfoInterface, l_customizerTransformInfoInterface),
        local(l_customizedTransformInfoInterface, send(l_transformInfoEntityInterface, jm_get, [l_viewName, send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, []), send(l_httpTransformInfoInterface, jm_getPageContext, [])])),
        ret(send(this, jm_getTransformInfoObjectConfigComponentNodes, [l_customizedTransformInfoInterface]))]).

    
jmethod('JcCustomizerUtil', i, jm_getTransformInfoObjectConfigComponentNodes, [l_transformInfoInterface],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("View Name: "), str(send(l_transformInfoInterface, jm_getName, []))), this, "getTransformInfoObjectConfigComponentNodes()"]))], []),
        local(l_transformInfoObjectConfigInterface, send(l_transformInfoInterface, jm_getObjectConfigInterface, [])),
        ret(send(l_transformInfoObjectConfigInterface, jm_getTransforms, []))]).

    
jmethod('JcCustomizerUtil', i, jm_getTransformInfoObjectConfigGroupComponentNodes, [l_transformInfoInterface],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("View Name: "), str(send(l_transformInfoInterface, jm_getName, []))), this, "getTransformInfoObjectConfigComponentNodes()"]))], []),
        local(l_transformInfoObjectConfigInterface, send(l_transformInfoInterface, jm_getObjectConfigInterface, [])),
        ret(send(l_transformInfoObjectConfigInterface, jm_getGroupTransforms, []))]).

    
jmethod('JcCustomizerUtil', i, jm_insert, [l_transformInfoInterface, l_domNodeInterface],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("View Name: "), str(send(l_transformInfoInterface, jm_getName, []))), this, "insert()"]))], []),
        local(l_transformInfoEntityInterface, scall('JcTransformInfoEntityBuilder', jm_getInstance, [])),
        local(l_allViewsToBeModified, send(this, jm_getTransformInfoObjectConfigGroupComponentNodes, [l_transformInfoInterface])),
        local(l_document, scall('JcDomDocumentHelper', jm_create, [])),
        do(send(l_document, jm_appendChild, [send(l_domNodeInterface, jm_toXmlNode, [l_document])])),
        local(l_documentString, scall('JcXmlDocumentHelper', jm_toString, [l_document])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(l_stringBuffer, jm_append, ["Total Views For Modification: "])),
            do(send(l_stringBuffer, jm_appendint, [send(l_allViewsToBeModified, jm_size, [])])),
            do(send(l_stringBuffer, jm_append, [" New Xml/Data: "])),
            do(send(l_stringBuffer, jm_append, [l_documentString])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "insert()"]))], []),
        do(send(l_transformInfoInterface, jm_setData, [l_documentString])),
        local(l_size, send(l_allViewsToBeModified, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_transformInfo, send(l_allViewsToBeModified, jm_get, [l_index])),
            local(l_viewNameOfViewToBeModified, send(l_transformInfo, jm_getName, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, [send(l_transformInfoInterface, jm_getName, [])])),
                do(send(l_stringBuffer, jm_append, [" is modifying view: "])),
                do(send(l_stringBuffer, jm_append, [l_viewNameOfViewToBeModified])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "insert()"]))], []),
            local(l_httpTransformInfoInterface, l_transformInfoInterface),
            local(l_specifiedTransformInfoInterface, send(l_transformInfoEntityInterface, jm_get, [l_viewNameOfViewToBeModified, send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, []), send(l_httpTransformInfoInterface, jm_getPageContext, [])])),
            if(eq(l_specifiedTransformInfoInterface, null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                    do(send(l_stringBuffer, jm_append, [send(l_transformInfoInterface, jm_getName, [])])),
                    do(send(l_stringBuffer, jm_append, [" is unable to add data to view: "])),
                    do(send(l_stringBuffer, jm_append, [l_viewNameOfViewToBeModified])),
                    do(send(l_stringBuffer, jm_append, [" since it does not exist"])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "insert()"]))], [])], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(send(l_transformInfoInterface, jm_getName, [])), str(" is adding data to view: "))), str(l_viewNameOfViewToBeModified)), this, "insert()"]))], []),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                    do(send(l_stringBuffer, jm_append, [l_viewNameOfViewToBeModified])),
                    do(send(l_stringBuffer, jm_append, [" is changing data in "])),
                    do(send(l_stringBuffer, jm_append, [send(send(l_specifiedTransformInfoInterface, jm_getDataFilePath, []), jm_toString, [])])),
                    do(send(l_stringBuffer, jm_append, [jesc(" to the following data:\\n")])),
                    do(send(l_stringBuffer, jm_append, [l_documentString])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "insert()"]))], []),
                do(send(this, jm_write, [l_specifiedTransformInfoInterface, l_documentString]))])])]).

    
jmethod('JcCustomizerUtil', i, jm_write, [l_specifiedTransformInfoInterface, l_documentString],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("View Name: "), str(send(l_specifiedTransformInfoInterface, jm_getName, []))), this, "write()"]))], []),
        local(l_transformInfoEntityInterface, scall('JcTransformInfoEntityBuilder', jm_getInstance, [])),
        do(send(l_specifiedTransformInfoInterface, jm_setData, [l_documentString])),
        do(send(l_transformInfoEntityInterface, jm_update, [send(l_specifiedTransformInfoInterface, jm_toHashMap, [])]))]).

    
jmethod('JcCustomizerUtil', i, jm_getViewDataForComponentsInObjectConfig, [l_transformInfoInterface],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("View Name: "), str(send(l_transformInfoInterface, jm_getName, []))), this, "getViewDataForComponentsInObjectConfig()"]))], []),
        local(l_transformInfoObjectConfigInterface, send(l_transformInfoInterface, jm_getObjectConfigInterface, [])),
        local(l_allViewsToBeModified, send(l_transformInfoObjectConfigInterface, jm_getGroupTransforms, [])),
        local(l_transformInfoEntityInterface, scall('JcTransformInfoEntityBuilder', jm_getInstance, [])),
        local(l_size, send(l_allViewsToBeModified, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_nextTransformInfoInterface, send(l_allViewsToBeModified, jm_get, [l_index])),
            local(l_viewNameOfViewToBeModified, send(l_nextTransformInfoInterface, jm_getName, [])),
            local(l_httpTransformInfoInterface, l_transformInfoInterface),
            local(l_specifiedTransformInfoInterface, send(l_transformInfoEntityInterface, jm_get, [l_viewNameOfViewToBeModified, send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, []), send(l_httpTransformInfoInterface, jm_getPageContext, [])])),
            ret(send(l_specifiedTransformInfoInterface, jm_getDataDocument, []))]),
        throw(new('JcException', ["No Components Specified in ObjectConfig"]))]).

