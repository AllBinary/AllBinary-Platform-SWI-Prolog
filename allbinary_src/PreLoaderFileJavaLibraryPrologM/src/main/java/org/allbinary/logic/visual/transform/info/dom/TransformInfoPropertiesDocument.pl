% Generated Code Do Not Modify

jclass('JcTransformInfoPropertiesDocument', 'JObject', [], [f_logUtil = null, f_document = null], [], 'org.allbinary.logic.visual.transform.info.dom', class).

jmethod('JcTransformInfoPropertiesDocument', s, jclinit, [],
    [nop]).

    
jmethod('JcTransformInfoPropertiesDocument', s, jnew, [l_filePath],
    [ret(alloc('JcTransformInfoPropertiesDocument', jinit_JcTransformInfoPropertiesDocument, [l_filePath], false))]).

jmethod('JcTransformInfoPropertiesDocument', i, jinit_JcTransformInfoPropertiesDocument, [l_filePath],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_xmlFile, scall('JcAbFile', jm_createAbFile, [l_filePath])),
        set(fld(this, f_document), scall('JcDomDocumentFileHelper', jm_createDocument, [l_xmlFile]))]).

    
jmethod('JcTransformInfoPropertiesDocument', i, jm_toTransformInfoPropertiesHashMap, [],
    [nop,
        try([
            local(l_transformInfoPropertiesHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            local(l_transformInfosNode, send(send(fld(this, f_document), jm_getElementsByTagName, [fld(scall('JcTransformInfosData', jm_getInstance, []), f_NAME)]), jm_item, [0])),
            local(l_transformInfosChildNodeList, send(l_transformInfosNode, jm_getChildNodes, [])),
            local(l_transformInfoNodeVector, scall('JcDomSearchHelper', jm_getAllNodes, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_NAME), l_transformInfosChildNodeList])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Size: "), str(send(l_transformInfoNodeVector, jm_size, []))), this, "toTransformInfoPropertiesHashMap()"]))], []),
            local(l_size, send(l_transformInfoNodeVector, jm_size, [])),
            local(l_node, null),
            local(l_transformInfoProperties, null),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_node, send(l_transformInfoNodeVector, jm_get, [l_index])),
                set(l_transformInfoProperties, send(scall('JcTransformInfoPropertiesFactory', jm_getInstance, []), jm_getInstance, [l_node])),
                do(send(l_transformInfoPropertiesHashMap, jm_put, [send(l_transformInfoProperties, jm_getName, []), l_transformInfoProperties]))]),
            ret(l_transformInfoPropertiesHashMap)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "toTransformInfoPropertiesHashMap()", l_e]))], []),
            ret(null)])], none)]).

