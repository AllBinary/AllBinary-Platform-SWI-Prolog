% Generated Code Do Not Modify

jclass('JcTransformInfoObjectConfig', 'JObject', ['JcTransformInfoObjectConfigInterface'], [f_logUtil = null, f_commonStrings = null, f_ownerTransformInfoInterface = null, f_document = null, f_outputTypeName = null], [], 'org.allbinary.logic.visual.transform.info.objectConfig', class).

jmethod('JcTransformInfoObjectConfig', s, jclinit, [],
    [nop]).

    
jmethod('JcTransformInfoObjectConfig', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcTransformInfoObjectConfig', jinit_JcTransformInfoObjectConfig, [l_transformInfoInterface], false))]).

jmethod('JcTransformInfoObjectConfig', i, jinit_JcTransformInfoObjectConfig, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_ownerTransformInfoInterface), l_transformInfoInterface),
        do(send(this, jm_createDocument, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["TransformInfo: "])),
            if(ne(fld(this, f_ownerTransformInfoInterface), null), [
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_ownerTransformInfoInterface), jm_getName, [])]))], [
                do(send(l_stringBuffer, jm_append, ["No Owner!?#@"]))]),
            do(send(l_stringBuffer, jm_append, [jesc("\\nConstructed with document: ")])),
            do(send(l_stringBuffer, jm_append, [send(this, jm_toString, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "Constructor(TransformInfoInterface)"]))], [])]).

    
jmethod('JcTransformInfoObjectConfig', s, jnew, [l_transformInfoInterface, l_document],
    [ret(alloc('JcTransformInfoObjectConfig', jinit_JcTransformInfoObjectConfig, [l_transformInfoInterface, l_document], false))]).

jmethod('JcTransformInfoObjectConfig', i, jinit_JcTransformInfoObjectConfig, [l_transformInfoInterface, l_document],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_ownerTransformInfoInterface), l_transformInfoInterface),
        set(fld(this, f_document), l_document),
        local(l_node, scall('JcDomSearchHelper', jm_getNodeNoThrow, [fld(scall('JcOutputTypeData', jm_getInstance, []), f_NAME), send(send(this, jm_getRootNode, []), jm_getChildNodes, [])])),
        if(ne(l_node, null), [
            do(send(this, jm_setOutputTypeName, [scall('JcDomNodeHelper', jm_getTextNodeValue, [l_node])]))], []),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["TransformInfo: "])),
            if(ne(fld(this, f_ownerTransformInfoInterface), null), [
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_ownerTransformInfoInterface), jm_getName, [])]))], [
                do(send(l_stringBuffer, jm_append, ["No Owner!?#@"]))]),
            do(send(l_stringBuffer, jm_append, [jesc("\\nConstructed with document: ")])),
            do(send(l_stringBuffer, jm_append, [send(this, jm_toString, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "Constructor(TransformInfoInterface, Document)"]))], [])]).

    
jmethod('JcTransformInfoObjectConfig', s, jnew, [l_transformInfoInterface, l_name, l_type],
    [ret(alloc('JcTransformInfoObjectConfig', jinit_JcTransformInfoObjectConfig, [l_transformInfoInterface, l_name, l_type], false))]).

jmethod('JcTransformInfoObjectConfig', i, jinit_JcTransformInfoObjectConfig, [l_transformInfoInterface, l_name, l_type],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_ownerTransformInfoInterface), l_transformInfoInterface),
        do(send(this, jm_createDocument, [])),
        local(l_configNameAttr, send(fld(this, f_document), jm_createAttribute, [fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_NAME)])),
        do(send(l_configNameAttr, jm_setValue, [l_name])),
        local(l_objectConfigNode, send(send(fld(this, f_document), jm_getElementsByTagName, [fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_NAME)]), jm_item, [0])),
        do(send(l_objectConfigNode, jm_appendChild, [l_configNameAttr])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["TransformInfo: "])),
            if(ne(fld(this, f_ownerTransformInfoInterface), null), [
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_ownerTransformInfoInterface), jm_getName, [])]))], [
                do(send(l_stringBuffer, jm_append, ["No Owner!?#@"]))]),
            do(send(l_stringBuffer, jm_append, [jesc("\\nConstructed with document: ")])),
            do(send(l_stringBuffer, jm_append, [send(this, jm_toString, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "Constructor(TransformInfoInterface, name, type)"]))], [])]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_createDocument, [],
    [nop,
        set(fld(this, f_document), scall('JcDomDocumentHelper', jm_create, [])),
        local(l_objectConfigNode, send(fld(this, f_document), jm_createElement, [fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_NAME)])),
        do(send(fld(this, f_document), jm_appendChild, [l_objectConfigNode]))]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(fld(this, f_ownerTransformInfoInterface))]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_toXmlDoc, [],
    [nop,
        ret(fld(this, f_document))]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_setDocument, [l_document],
    [nop,
        set(fld(this, f_document), l_document)]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_containsView, [l_transformInfoInterface],
    [nop,
        local(l_objectConfigNode, send(send(fld(this, f_document), jm_getElementsByTagName, [fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_NAME)]), jm_item, [0])),
        local(l_viewNodeList, send(l_objectConfigNode, jm_getChildNodes, [])),
        local(l_numberOfViews, send(l_viewNodeList, jm_getLength, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_numberOfViews), [do(pre(l_index, i, 1))], [
            local(l_viewNode, send(l_viewNodeList, jm_item, [l_index])),
            local(l_viewAttributes, send(l_viewNode, jm_getAttributes, [])),
            local(l_attrNode, send(l_viewAttributes, jm_getNamedItem, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_NAME)])),
            if(eq(send(send(l_transformInfoInterface, jm_getName, []), jm_compareTo, [send(l_attrNode, jm_getValue, [])]), 0), [
                ret(true)], [])]),
        ret(false)]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_getTemplateAttributes, [],
    [nop,
        local(l_componentNode, send(send(fld(this, f_document), jm_getElementsByTagName, [fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_NAME)]), jm_item, [0])),
        ret(send(l_componentNode, jm_getAttributes, []))]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_getName, [],
    [nop,
        local(l_attrNode, send(send(this, jm_getTemplateAttributes, []), jm_getNamedItem, [fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_NAME)])),
        ret(send(l_attrNode, jm_getValue, []))]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_setName, [l_name],
    [nop,
        local(l_attrNode, send(send(this, jm_getTemplateAttributes, []), jm_getNamedItem, [fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_NAME)])),
        do(send(l_attrNode, jm_setValue, [l_name]))]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_getNodeVector, [l_nodeName],
    [nop,
        local(l_componentsNodeList, send(fld(this, f_document), jm_getElementsByTagName, [l_nodeName])),
        if(and(ne(l_componentsNodeList, null), cmp(gt, send(l_componentsNodeList, jm_getLength, []), 0)), [
            local(l_viewNodeVector, scall('JcDomSearchHelper', jm_getAllNodes, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_NAME), send(send(l_componentsNodeList, jm_item, [0]), jm_getChildNodes, [])])),
            local(l_numberOfViews, send(l_viewNodeVector, jm_size, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Number Of "])),
                do(send(l_stringBuffer, jm_append, [l_nodeName])),
                do(send(l_stringBuffer, jm_append, [" Nodes: "])),
                do(send(l_stringBuffer, jm_appendint, [l_numberOfViews])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "getNodeVector(nodename)"]))], []),
            ret(l_viewNodeVector)], []),
        ret(new('JcBasicArrayListD', []))]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_getTransformDomNodes, [l_nodeName],
    [nop,
        local(l_viewVector, new('JcBasicArrayListD', [])),
        local(l_viewNodeVector, send(this, jm_getNodeVector, [l_nodeName])),
        local(l_size, send(l_viewNodeVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_viewNode, send(l_viewNodeVector, jm_get, [l_index])),
            do(send(l_viewVector, jm_add, [new('JcTransformInfoDomNode', [l_viewNode])]))]),
        ret(l_viewVector)]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_getTransforms, [l_nodeName],
    [nop,
        local(l_viewVector, new('JcBasicArrayListD', [])),
        local(l_viewNodeVector, send(this, jm_getNodeVector, [l_nodeName])),
        local(l_size, send(l_viewNodeVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_viewNode, send(l_viewNodeVector, jm_get, [l_index])),
            do(send(l_viewVector, jm_add, [send(new('JcTransformInfoDomNode', [l_viewNode]), jm_getTransformInfoInterface, [])]))]),
        ret(l_viewVector)]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_getTransformsGroup, [l_group],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Started: "), str(l_group)), this, "getTransformsGroup()"]))], []),
        local(l_viewVector, new('JcBasicArrayListD', [])),
        local(l_GROUP, fld(scall('JcTransformInfosData', jm_getInstance, []), f_GROUP)),
        local(l_componentsNodeList, send(fld(this, f_document), jm_getElementsByTagName, [l_GROUP])),
        if(and(ne(l_componentsNodeList, null), cmp(gt, send(l_componentsNodeList, jm_getLength, []), 0)), [
            local(l_componentsNode, send(l_componentsNodeList, jm_item, [0])),
            local(l_length, send(l_componentsNodeList, jm_getLength, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_length), [do(pre(l_index, i, 1))], [
                local(l_node, send(l_componentsNodeList, jm_item, [l_index])),
                local(l_attributes, send(l_node, jm_getAttributes, [])),
                local(l_attrNode, send(l_attributes, jm_getNamedItem, [l_GROUP])),
                local(l_value, send(l_attrNode, jm_getValue, [])),
                if(eq(send(l_value, jm_compareTo, [l_group]), 0), [
                    set(l_componentsNode, l_node),
                    break], [])]),
            local(l_viewNodeVector, scall('JcDomSearchHelper', jm_getAllNodes, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_NAME), send(l_componentsNode, jm_getChildNodes, [])])),
            local(l_numberOfViews, send(l_viewNodeVector, jm_size, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Number Of Nodes: "), str(l_numberOfViews)), this, "getTransformsGroup()"]))], []),
            local(l_size, send(l_viewNodeVector, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_viewNode, send(l_viewNodeVector, jm_get, [l_index])),
                do(send(l_viewVector, jm_add, [new('JcTransformInfoDomNode', [l_viewNode])]))])], [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                if(eq(l_componentsNodeList, null), [
                    do(send(fld(this, f_logUtil), jm_putF, ["Number Of Nodes: NULL", this, "getTransformsGroup()"]))], [
                    do(send(fld(this, f_logUtil), jm_putF, ["Number Of Nodes: 0", this, "getTransformsGroup()"]))])], [])]),
        ret(l_viewVector)]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_getTransformDomNodes, [],
    [nop,
        ret(send(this, jm_getTransformDomNodes, [fld(scall('JcTransformInfosData', jm_getInstance, []), f_GROUP)]))]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_getTransforms, [],
    [nop,
        ret(send(this, jm_getTransforms, [fld(scall('JcTransformInfosData', jm_getInstance, []), f_NAME)]))]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_getGroupTransforms, [],
    [nop,
        ret(send(this, jm_getTransforms, [fld(scall('JcTransformInfosData', jm_getInstance, []), f_GROUP)]))]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_getParentTransforms, [],
    [nop,
        ret(send(this, jm_getTransforms, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_PARENT)]))]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_getRootNode, [],
    [nop,
        ret(send(send(fld(this, f_document), jm_getElementsByTagName, [fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_NAME)]), jm_item, [0]))]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_setOutputTypeName, [l_outputTypeName],
    [nop,
        set(fld(this, f_outputTypeName), l_outputTypeName)]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_getOutputTypeName, [],
    [nop,
        ret(fld(this, f_outputTypeName))]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_getInputOutputTypeName, [],
    [nop,
        local(l_node, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcInputOutputTypeData', jm_getInstance, []), f_NAME), send(send(this, jm_getRootNode, []), jm_getChildNodes, [])])),
        ret(scall('JcDomNodeHelper', jm_getTextNodeValue, [l_node]))]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_getInputOutputTypeFile, [],
    [nop,
        local(l_node, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcInputOutputTypeData', jm_getInstance, []), f_FILE), send(send(this, jm_getRootNode, []), jm_getChildNodes, [])])),
        ret(scall('JcDomNodeHelper', jm_getTextNodeValue, [l_node]))]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_getImportUriPath, [],
    [nop,
        local(l_node, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcXslData', jm_getInstance, []), f_ROOT_IMPORT_URI), send(send(this, jm_getRootNode, []), jm_getChildNodes, [])])),
        ret(scall('JcDomNodeHelper', jm_getTextNodeValue, [l_node]))]).

    
jmethod('JcTransformInfoObjectConfig', i, jm_toString, [],
    [nop,
        try([
            if(ne(fld(this, f_document), null), [
                ret(scall('JcXmlDocumentHelper', jm_toString, [fld(this, f_document)]))], [
                ret(null)])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["DOM Document error", this, fld(fld(this, f_commonStrings), f_TOSTRING)]))], []),
            ret(null)])], none)]).

