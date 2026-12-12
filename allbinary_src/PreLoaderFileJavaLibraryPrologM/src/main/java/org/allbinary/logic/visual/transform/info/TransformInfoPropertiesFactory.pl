% Generated Code Do Not Modify

jclass('JcTransformInfoPropertiesFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfoPropertiesFactory', s, jclinit, [],
    [nop,
        set(sf('JcTransformInfoPropertiesFactory', 'instance'), new('JcTransformInfoPropertiesFactory', []))]).

    
jmethod('JcTransformInfoPropertiesFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformInfoPropertiesFactory', 'instance'))]).

    
jmethod('JcTransformInfoPropertiesFactory', s, jnew, [],
    [ret(alloc('JcTransformInfoPropertiesFactory', jinit_JcTransformInfoPropertiesFactory, [], false))]).

jmethod('JcTransformInfoPropertiesFactory', i, jinit_JcTransformInfoPropertiesFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTransformInfoPropertiesFactory', i, jm_getInstance, [l_node],
    [nop,
        local(l_transformInfoChildNodeList, send(l_node, jm_getChildNodes, [])),
        local(l_transformInfoData, scall('JcTransformInfoData', jm_getInstance, [])),
        local(l_attributes, send(l_node, jm_getAttributes, [])),
        local(l_attrNode, send(l_attributes, jm_getNamedItem, [fld(l_transformInfoData, f_NAME)])),
        local(l_name, send(l_attrNode, jm_getValue, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_NEXT)), str(" View Name: "))), str(l_name)), this, "toTransformInfoPropertiesHashMap()"]))], []),
        local(l_labelNode, scall('JcDomSearchHelper', jm_getNodeNoThrow, [fld(l_transformInfoData, f_LABEL), l_transformInfoChildNodeList])),
        local(l_label, scall('JcDomNodeHelper', jm_getTextNodesValue, [l_labelNode])),
        if(eq(l_label, null), [
            set(l_label, l_name)], []),
        local(l_descriptionNode, scall('JcDomSearchHelper', jm_getNode, [fld(l_transformInfoData, f_DESCRIPTION), l_transformInfoChildNodeList])),
        local(l_description, scall('JcDomNodeHelper', jm_getTextNodesValue, [l_descriptionNode])),
        local(l_objectFileNode, scall('JcDomSearchHelper', jm_getNode, [fld(l_transformInfoData, f_OBJECTFILENAME), l_transformInfoChildNodeList])),
        local(l_objectFileName, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_objectFileNode])),
        local(l_objectConfigFileNode, scall('JcDomSearchHelper', jm_getNode, [fld(l_transformInfoData, f_OBJECTCONFIGFILENAME), l_transformInfoChildNodeList])),
        local(l_objectConfigFileName, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_objectConfigFileNode])),
        local(l_templateFileNode, scall('JcDomSearchHelper', jm_getNode, [fld(l_transformInfoData, f_TEMPLATEFILENAME), l_transformInfoChildNodeList])),
        local(l_templateFileName, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_templateFileNode])),
        local(l_transformInfoProperties, new('JcTransformInfoProperties', [l_name, l_label, l_description, l_objectFileName, l_objectConfigFileName, l_templateFileName])),
        ret(l_transformInfoProperties)]).

