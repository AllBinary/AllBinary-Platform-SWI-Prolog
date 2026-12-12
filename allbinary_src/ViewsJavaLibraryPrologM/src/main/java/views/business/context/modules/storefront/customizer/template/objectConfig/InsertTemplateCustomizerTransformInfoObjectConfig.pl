% Generated Code Do Not Modify

jclass('JcInsertTemplateCustomizerTransformInfoObjectConfig', 'JcNoTemplateTransformInfoObjectConfig', [], [f_logUtil_InsertTemplateCustomizerTransformInfoObjectConfig = null], [], 'views.business.context.modules.storefront.customizer.template.objectConfig', class).

jmethod('JcInsertTemplateCustomizerTransformInfoObjectConfig', s, jclinit, [],
    [nop,
        do(scall('JcNoTemplateTransformInfoObjectConfig', jclinit, []))]).

    
jmethod('JcInsertTemplateCustomizerTransformInfoObjectConfig', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcInsertTemplateCustomizerTransformInfoObjectConfig', jinit_JcInsertTemplateCustomizerTransformInfoObjectConfig, [l_transformInfoInterface], false))]).

jmethod('JcInsertTemplateCustomizerTransformInfoObjectConfig', i, jinit_JcInsertTemplateCustomizerTransformInfoObjectConfig, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcNoTemplateTransformInfoObjectConfig', jinit_JcNoTemplateTransformInfoObjectConfig, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_InsertTemplateCustomizerTransformInfoObjectConfig), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcInsertTemplateCustomizerTransformInfoObjectConfig', s, jnew, [l_transformInfoInterface, l_document],
    [ret(alloc('JcInsertTemplateCustomizerTransformInfoObjectConfig', jinit_JcInsertTemplateCustomizerTransformInfoObjectConfig, [l_transformInfoInterface, l_document], false))]).

jmethod('JcInsertTemplateCustomizerTransformInfoObjectConfig', i, jinit_JcInsertTemplateCustomizerTransformInfoObjectConfig, [l_transformInfoInterface, l_document],
    [nop,
        do(nv(this, 'JcNoTemplateTransformInfoObjectConfig', jinit_JcNoTemplateTransformInfoObjectConfig, [l_transformInfoInterface, l_document])),
        set(fld(this, f_logUtil_InsertTemplateCustomizerTransformInfoObjectConfig), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setDocument, [send(this, jm_generate, [send(this, jm_toXmlDoc, [])])]))]).

    
jmethod('JcInsertTemplateCustomizerTransformInfoObjectConfig', s, jnew, [l_transformInfoInterface, l_name, l_type],
    [ret(alloc('JcInsertTemplateCustomizerTransformInfoObjectConfig', jinit_JcInsertTemplateCustomizerTransformInfoObjectConfig, [l_transformInfoInterface, l_name, l_type], false))]).

jmethod('JcInsertTemplateCustomizerTransformInfoObjectConfig', i, jinit_JcInsertTemplateCustomizerTransformInfoObjectConfig, [l_transformInfoInterface, l_name, l_type],
    [nop,
        do(nv(this, 'JcNoTemplateTransformInfoObjectConfig', jinit_JcNoTemplateTransformInfoObjectConfig, [l_transformInfoInterface, l_name, l_type])),
        set(fld(this, f_logUtil_InsertTemplateCustomizerTransformInfoObjectConfig), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setDocument, [send(this, jm_generate, [send(this, jm_toXmlDoc, [])])]))]).

    
jmethod('JcInsertTemplateCustomizerTransformInfoObjectConfig', i, jm_set, [l_aParentViewName],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_InsertTemplateCustomizerTransformInfoObjectConfig), jm_putF, [cat(str("Setting: "), str(l_aParentViewName)), this, "set()"]))], []),
        local(l_document, send(this, jm_toXmlDoc, [])),
        local(l_parentComponentsNodeList, send(l_document, jm_getElementsByTagName, [fld(scall('JcTransformInfosData', jm_getInstance, []), f_NAME)])),
        if(and(ne(l_parentComponentsNodeList, null), cmp(gt, send(l_parentComponentsNodeList, jm_getLength, []), 0)), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_InsertTemplateCustomizerTransformInfoObjectConfig), jm_putF, ["Replacing", this, "set()"]))], []),
            local(l_componentNode, send(send(send(l_parentComponentsNodeList, jm_item, [0]), jm_getChildNodes, []), jm_item, [0])),
            if(ne(l_componentNode, null), [
                do(send(l_document, jm_removeChild, [l_componentNode]))], []),
            do(send(send(l_parentComponentsNodeList, jm_item, [0]), jm_appendChild, [send(new('JcTransformInfoDomNodeView', [l_aParentViewName]), jm_toXmlNode, [l_document])]))], [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_InsertTemplateCustomizerTransformInfoObjectConfig), jm_putF, ["Setting", this, "set()"]))], []),
            local(l_objectConfigNode, send(send(l_document, jm_getElementsByTagName, [fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_NAME)]), jm_item, [0])),
            local(l_parentComponentsNode, send(l_document, jm_createElement, [fld(scall('JcTransformInfosData', jm_getInstance, []), f_NAME)])),
            do(send(l_objectConfigNode, jm_appendChild, [l_parentComponentsNode])),
            local(l_transformInfoDomNodeView, new('JcTransformInfoDomNodeView', [l_aParentViewName])),
            do(send(l_parentComponentsNode, jm_appendChild, [send(l_transformInfoDomNodeView, jm_toXmlNode, [l_document])]))])]).

