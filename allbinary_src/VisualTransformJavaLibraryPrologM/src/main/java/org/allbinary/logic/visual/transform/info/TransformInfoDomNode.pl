% Generated Code Do Not Modify

jclass('JcTransformInfoDomNode', 'JObject', [], [f_logUtil = null, f_transformInfoInterface = null, f_mappedName = null], [], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfoDomNode', s, jclinit, [],
    [nop]).

    
jmethod('JcTransformInfoDomNode', s, jnew, [l_node],
    [ret(alloc('JcTransformInfoDomNode', jinit_JcTransformInfoDomNode, [l_node], false))]).

jmethod('JcTransformInfoDomNode', i, jinit_JcTransformInfoDomNode, [l_node],
    [ret(overload(this, [jinit_JcTransformInfoDomNode__1, jinit_JcTransformInfoDomNode__2], [['L:JcNode'], ['L:JcTransformInfoInterface']], [l_node]))]).

jmethod('JcTransformInfoDomNode', i, jinit_JcTransformInfoDomNode__1, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Constructing TransformInfo From TransformInfoDomNode: "), str(send(l_node, jm_getNodeName, []))), this, "TransformInfoDomNode(Node node)"]))], []),
        local(l_transformInfoData, scall('JcTransformInfoData', jm_getInstance, [])),
        local(l_attributes, send(l_node, jm_getAttributes, [])),
        local(l_attrNode, send(l_attributes, jm_getNamedItem, [fld(l_transformInfoData, f_NAME)])),
        local(l_name, send(l_attrNode, jm_getValue, [])),
        local(l_nodeList, send(l_node, jm_getChildNodes, [])),
        if(cmp(gt, send(l_nodeList, jm_getLength, []), 1), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Constructing Complete TransformInfo Node For: "])),
                do(send(l_stringBuffer, jm_append, [l_name])),
                do(send(l_stringBuffer, jm_append, [" with "])),
                do(send(l_stringBuffer, jm_appendint, [conv(i, send(l_nodeList, jm_getLength, []))])),
                do(send(l_stringBuffer, jm_append, [" children"])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "TransformInfoObjectConfigComponent(Node node)"]))], []),
            local(l_objectFileNameNode, scall('JcDomSearchHelper', jm_getNode, [fld(l_transformInfoData, f_OBJECTFILENAME), l_nodeList])),
            local(l_objectFileName, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_objectFileNameNode])),
            local(l_objectConfigFileNameNode, scall('JcDomSearchHelper', jm_getNode, [fld(l_transformInfoData, f_OBJECTCONFIGFILENAME), l_nodeList])),
            local(l_objectConfigFileName, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_objectConfigFileNameNode])),
            local(l_templateFileNameNode, scall('JcDomSearchHelper', jm_getNode, [fld(l_transformInfoData, f_TEMPLATEFILENAME), l_nodeList])),
            local(l_templateFileName, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_templateFileNameNode])),
            local(l_dataFileNameNode, scall('JcDomSearchHelper', jm_getNode, [fld(l_transformInfoData, f_DATAFILENAME), l_nodeList])),
            local(l_dataFileName, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_dataFileNameNode])),
            set(fld(this, f_transformInfoInterface), new('JcTransformInfo', [l_name, l_objectFileName, l_objectConfigFileName, l_templateFileName, l_dataFileName]))], [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Constructing Partial TransformInfo Node For: "])),
                do(send(l_stringBuffer, jm_append, [l_name])),
                do(send(l_stringBuffer, jm_append, [" with "])),
                do(send(l_stringBuffer, jm_appendint, [conv(i, send(l_nodeList, jm_getLength, []))])),
                do(send(l_stringBuffer, jm_append, [" children"])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "TransformInfoObjectConfigComponent(Node node)"]))], []),
            set(fld(this, f_transformInfoInterface), new('JcTransformInfo', [l_name]))]),
        local(l_templateAttrNode, send(l_attributes, jm_getNamedItem, [fld(l_transformInfoData, f_MAPPED)])),
        if(ne(l_templateAttrNode, null), [
            set(fld(this, f_mappedName), send(l_templateAttrNode, jm_getValue, []))], [
            set(fld(this, f_mappedName), send(send(this, jm_getTransformInfoInterface, []), jm_getName, []))])]).

    
jmethod('JcTransformInfoDomNode', i, jinit_JcTransformInfoDomNode__2, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface),
        set(fld(this, f_mappedName), send(l_transformInfoInterface, jm_getName, []))]).

    
jmethod('JcTransformInfoDomNode', s, jnew, [l_transformInfoInterface, l_mappedName],
    [ret(alloc('JcTransformInfoDomNode', jinit_JcTransformInfoDomNode, [l_transformInfoInterface, l_mappedName], false))]).

jmethod('JcTransformInfoDomNode', i, jinit_JcTransformInfoDomNode, [l_transformInfoInterface, l_mappedName],
    [ret(overload(this, [jinit_JcTransformInfoDomNode__1, jinit_JcTransformInfoDomNode__2], [['L:JcTransformInfoInterface', 'T'], ['T', 'T']], [l_transformInfoInterface, l_mappedName]))]).

jmethod('JcTransformInfoDomNode', i, jinit_JcTransformInfoDomNode__1, [l_transformInfoInterface, l_mappedName],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface),
        set(fld(this, f_mappedName), l_mappedName)]).

    
jmethod('JcTransformInfoDomNode', i, jinit_JcTransformInfoDomNode__2, [l_name, l_mappedName],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_transformInfoInterface), new('JcTransformInfo', [l_name])),
        set(fld(this, f_mappedName), l_mappedName)]).

    
jmethod('JcTransformInfoDomNode', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(fld(this, f_transformInfoInterface))]).

    
jmethod('JcTransformInfoDomNode', i, jm_getMappedName, [],
    [nop,
        ret(fld(this, f_mappedName))]).

    
jmethod('JcTransformInfoDomNode', i, jm_getReplaceKey, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [jesc("<transform:component name=\\\"")])),
        do(send(l_stringBuffer, jm_append, ["body"])),
        do(send(l_stringBuffer, jm_append, [jesc("\\\"/>")])),
        local(l_key, send(l_stringBuffer, jm_toString, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Component Key: "), str(l_key)), this, "getReplaceKey()"]))], []),
        ret(l_key)]).

