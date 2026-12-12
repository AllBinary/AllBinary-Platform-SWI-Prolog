% Generated Code Do Not Modify

jclass('JcNameSpaceRequestParams', 'JcRequestParams', [], [f_logUtil_NameSpaceRequestParams = null], [], 'org.allbinary.logic.communication.http.request', class).

jmethod('JcNameSpaceRequestParams', s, jclinit, [],
    [nop,
        do(scall('JcRequestParams', jclinit, []))]).

    
jmethod('JcNameSpaceRequestParams', s, jnew, [],
    [ret(alloc('JcNameSpaceRequestParams', jinit_JcNameSpaceRequestParams, [], false))]).

jmethod('JcNameSpaceRequestParams', i, jinit_JcNameSpaceRequestParams, [],
    [nop,
        do(nv(this, 'JcRequestParams', jinit_JcRequestParams, [])),
        set(fld(this, f_logUtil_NameSpaceRequestParams), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, ["Constructing empty", this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcNameSpaceRequestParams', s, jnew, [l_httpServletRequest],
    [ret(alloc('JcNameSpaceRequestParams', jinit_JcNameSpaceRequestParams, [l_httpServletRequest], false))]).

jmethod('JcNameSpaceRequestParams', i, jinit_JcNameSpaceRequestParams, [l_httpServletRequest],
    [ret(overload(this, [jinit_JcNameSpaceRequestParams__1, jinit_JcNameSpaceRequestParams__2], [['L:JcHttpServletRequest'], ['L:JcPageContext']], [l_httpServletRequest]))]).

jmethod('JcNameSpaceRequestParams', i, jinit_JcNameSpaceRequestParams__1, [l_httpServletRequest],
    [nop,
        do(nv(this, 'JcRequestParams', jinit_JcRequestParams, [l_httpServletRequest])),
        set(fld(this, f_logUtil_NameSpaceRequestParams), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, ["Constructing from HttpServletRequest", this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcNameSpaceRequestParams', i, jinit_JcNameSpaceRequestParams__2, [l_pageContext],
    [nop,
        do(nv(this, 'JcRequestParams', jinit_JcRequestParams, [l_pageContext])),
        set(fld(this, f_logUtil_NameSpaceRequestParams), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, ["Constructing from PageContext", this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcNameSpaceRequestParams', i, jm_createPackageNode, [l_document, l_packageName, l_packagePropertiesHashMap],
    [nop,
        local(l_node, send(l_document, jm_createElement, [l_packageName])),
        local(l_propertyKeySet, send(l_packagePropertiesHashMap, jm_keySet, [])),
        local(l_propertyKeySetArray, send(l_propertyKeySet, jm_toArray, [])),
        local(l_size, alen(l_propertyKeySetArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_propertyName, idx(l_propertyKeySetArray, l_index)),
            local(l_propertyValue, send(l_packagePropertiesHashMap, jm_get, [l_propertyName])),
            local(l_propertyNode, scall('JcModDomHelper', jm_createTextNode, [l_document, l_propertyName, l_propertyValue])),
            do(send(l_node, jm_appendChild, [l_propertyNode]))]),
        ret(l_node)]).

    
jmethod('JcNameSpaceRequestParams', i, jm_createPackageMultiNode, [l_document, l_nameSpaceRequestParam, l_packageName, l_packagePropertiesHashMap],
    [nop,
        local(l_beginIndex, sendh(l_packageName, jm_indexOf, [91], ['C'])),
        local(l_indexValue, send(l_packageName, jm_substring, [bin(i, add, l_beginIndex, 1), bin(i, sub, send(l_packageName, jm_length, []), 1)])),
        local(l_multiElementPackage, send(l_packageName, jm_substring, [0, l_beginIndex])),
        local(l_selectedValue, send(l_nameSpaceRequestParam, jm_getValue, [])),
        local(l_propertyValue, send(l_packagePropertiesHashMap, jm_get, [sf('JcDomData', 'VALUE')])),
        if(ne(send(l_propertyValue, jm_compareTo, [sf('JcNameSpaceRequestParamData', 'VALUE')]), 0), [
            set(l_selectedValue, l_propertyValue)], []),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [cat(str(cat(str(cat(str(cat(str(cat(str(jesc("\\nAppending Multinode Element: ")), str(l_multiElementPackage))), str("["))), str(l_indexValue))), str("] "))), str(l_selectedValue)), this, "createPackageMultiNode"]))], []),
        local(l_nextNode, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, l_multiElementPackage, l_selectedValue])),
        local(l_indexNode, scall('JcModDomHelper', jm_createTextNode, [l_document, sf('JcDomData', 'INDEX'), l_indexValue])),
        do(send(l_nextNode, jm_appendChild, [l_indexNode])),
        ret(l_nextNode)]).

    
jmethod('JcNameSpaceRequestParams', i, jm_getRootNode, [l_rootElementPackage, l_packagePropertiesHashMap, l_document],
    [nop,
        local(l_rootNode, scall('JcDomSearchHelper', jm_getNodeNoThrow, [l_rootElementPackage, send(l_document, jm_getChildNodes, [])])),
        if(eq(l_rootNode, null), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [cat(str(cat(str(cat(str(cat(str(jesc("\\nAppending Document Root: ")), str(jesc("\\nElementName: ")))), str(l_rootElementPackage))), str(jesc("\\nProperties: ")))), str(send(l_packagePropertiesHashMap, jm_toString, []))), this, "getRootNode"]))], []),
            local(l_node, send(this, jm_createPackageNode, [l_document, l_rootElementPackage, l_packagePropertiesHashMap])),
            do(send(l_document, jm_appendChild, [l_node])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [cat(str(jesc("\\nAppended Document Created: ")), str(scall('JcXmlDocumentHelper', jm_toString, [l_document]))), this, "getRootNode"]))], []),
            ret(l_node)], [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [jesc("\\nUsing Existing Root Node"), this, "getRootNode"]))], []),
            ret(l_rootNode)])]).

    
jmethod('JcNameSpaceRequestParams', i, jm_addNewProperties, [l_document, l_node, l_nextPackagePropertiesHashMap],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [send(send(send(send(send(new('JcStringMaker', []), jm_append, [jesc("\\nAdding Any New Properties: ")]), jm_append, [send(l_nextPackagePropertiesHashMap, jm_toString, [])]), jm_append, [jesc("\\nto node: ")]), jm_append, [send(l_node, jm_getNodeName, [])]), jm_toString, []), this, "addNewProperties"]))], []),
        local(l_propertyNameSet, send(l_nextPackagePropertiesHashMap, jm_keySet, [])),
        local(l_propertyNameSetArray, send(l_propertyNameSet, jm_toArray, [])),
        local(l_size, alen(l_propertyNameSetArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_nextPropertyName, idx(l_propertyNameSetArray, l_index)),
            local(l_propertyValue, send(scall('JcStringUtil', jm_getInstance, []), jm_getNonNull, [send(l_nextPackagePropertiesHashMap, jm_get, [l_nextPropertyName])])),
            local(l_valueNode, scall('JcDomSearchHelper', jm_getNodeNoThrow, [l_nextPropertyName, send(l_node, jm_getChildNodes, [])])),
            if(ne(l_valueNode, null), [
                local(l_existingElementNodeTextNodeValue, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_valueNode])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                    do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [cat(str(cat(str(cat(str(cat(str(cat(str(cat(str(cat(str(cat(str(jesc("\\nIf property: \\\"")), str(l_nextPropertyName))), str(jesc(" is the same as:\\n")))), str("Node: "))), str(send(l_node, jm_getNodeName, [])))), str(" then: "))), str(l_propertyValue))), str("=="))), str(l_existingElementNodeTextNodeValue)), this, "addNewProperties"]))], []),
                if(ne(send(l_propertyValue, jm_compareTo, [l_existingElementNodeTextNodeValue]), 0), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                        do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, ["At least one Property from NameSpaceRequest Package was different from Node", this, "addNewProperties"]))], []),
                    throw(new('JcException', ["Property Modifications Should Not Occur"]))], [])], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                    do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [cat(str(cat(str(cat(str("Adding a new Property: "), str(l_nextPropertyName))), str("="))), str(l_propertyValue)), this, "addNewProperties"]))], []),
                local(l_newPropertyNode, scall('JcModDomHelper', jm_createTextNode, [l_document, l_nextPropertyName, l_propertyValue])),
                do(send(l_node, jm_appendChild, [l_newPropertyNode]))])]),
        ret(l_node)]).

    
jmethod('JcNameSpaceRequestParams', i, jm_isElementValueTextNodeEqual, [l_nextPackagePropertiesHashMap, l_node],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [cat(str(cat(str(cat(str(jesc("\\nComparing the value property in: ")), str(send(l_nextPackagePropertiesHashMap, jm_toString, [])))), str(jesc("\\nto node child leaves of node: ")))), str(send(l_node, jm_getNodeName, []))), this, "isElementValueTextNodeEqual"]))], []),
        local(l_propertyValue, send(l_nextPackagePropertiesHashMap, jm_get, [sf('JcDomData', 'VALUE')])),
        local(l_valueNode, scall('JcDomSearchHelper', jm_getNodeNoThrow, [sf('JcDomData', 'VALUE'), send(l_node, jm_getChildNodes, [])])),
        if(ne(l_valueNode, null), [
            local(l_existingElementNodeTextNodeValue, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_valueNode])),
            if(eq(send(l_propertyValue, jm_compareTo, [l_existingElementNodeTextNodeValue]), 0), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                    do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, ["Value Node is the same", this, "isElementValueTextNodeEqual"]))], []),
                ret(true)], [])], [
            ret(true)]),
        ret(false)]).

    
jmethod('JcNameSpaceRequestParams', i, jm_isElementValueTextNodeUnique, [l_nextPackagePropertiesHashMap, l_elementNodeVector],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [cat(str(cat(str(jesc("\\nComparing Properties of: ")), str(send(l_elementNodeVector, jm_size, [])))), str(" Nodes")), this, "isElementValueTextNodeUnique"]))], []),
        local(l_size, send(l_elementNodeVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_existingElementNode, send(l_elementNodeVector, jm_get, [l_index])),
            if(send(this, jm_isElementValueTextNodeEqual, [l_nextPackagePropertiesHashMap, l_existingElementNode]), [
                ret(l_index)], [])]),
        ret(neg(i, 1))]).

    
jmethod('JcNameSpaceRequestParams', i, jm_addChildren, [l_document, l_rootNode, l_nameSpaceRequestParam],
    [nop,
        local(l_node, l_rootNode),
        local(l_packageVector, send(l_nameSpaceRequestParam, jm_getPackages, [])),
        local(l_size, send(l_packageVector, jm_size, [])),
        for([local(l_index, 1)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_nextPackageName, send(l_packageVector, jm_get, [l_index])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [send(send(send(send(send(new('JcStringMaker', []), jm_append, [jesc("\\nTrying to Add Child to Node: ")]), jm_append, [send(l_node, jm_getNodeName, [])]), jm_append, [jesc("\\nwith new PackageName: ")]), jm_append, [l_nextPackageName]), jm_toString, []), this, "addChildren"]))], []),
            local(l_nextPackagePropertiesHashMap, send(l_nameSpaceRequestParam, jm_getPackageProperties, [l_index])),
            local(l_elementNodeVector, scall('JcDomSearchHelper', jm_getAllNodesNoThrow, [l_nextPackageName, send(l_node, jm_getChildNodes, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [cat(str(cat(str(jesc("\\nDocument Contains ")), str(send(l_elementNodeVector, jm_size, [])))), str(" Node(s) With Same Name")), this, "addChildren"]))], []),
            local(l_isElementValueTextNodeUniqueIndex, send(this, jm_isElementValueTextNodeUnique, [l_nextPackagePropertiesHashMap, l_elementNodeVector])),
            if(and(or(eq(send(l_elementNodeVector, jm_size, []), 0), eq(l_isElementValueTextNodeUniqueIndex, neg(i, 1))), not(send(l_nextPackageName, jm_endsWith, [fld(scall('JcCommonSeps', jm_getInstance, []), f_BRACKET_CLOSE)]))), [
                local(l_nextNode, send(this, jm_createPackageNode, [l_document, l_nextPackageName, l_nextPackagePropertiesHashMap])),
                do(send(l_node, jm_appendChild, [l_nextNode])),
                set(l_node, l_nextNode),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                    do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [cat(str(jesc("\\nAppended Package: ")), str(send(l_node, jm_getNodeName, []))), this, "addChildren"])),
                    do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [cat(str(jesc("\\nAppended Document Created: ")), str(scall('JcXmlDocumentHelper', jm_toString, [l_document]))), this, "addChildren"]))], [])], [
                if(send(l_nextPackageName, jm_endsWith, [fld(scall('JcCommonSeps', jm_getInstance, []), f_BRACKET_CLOSE)]), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                    do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, ["Package is MultiNode: just append", this, "addChildren"]))], []),
                local(l_nextNode, send(this, jm_createPackageMultiNode, [l_document, l_nameSpaceRequestParam, l_nextPackageName, l_nextPackagePropertiesHashMap])),
                do(send(l_node, jm_appendChild, [l_nextNode])),
                set(l_node, l_nextNode),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                    do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [cat(str(jesc("\\nAppended Multinode Element: ")), str(scall('JcXmlDocumentHelper', jm_toString, [l_document]))), this, "addChildren"]))], [])], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                    do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, ["Value Node already exists: Now compare (properties to leaf nodes)", this, "addChildren"]))], []),
                local(l_nodeNameDuplicateNode, send(l_elementNodeVector, jm_get, [l_isElementValueTextNodeUniqueIndex])),
                set(l_node, send(this, jm_addNewProperties, [l_document, l_nodeNameDuplicateNode, l_nextPackagePropertiesHashMap])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                    do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [jesc("\\nDuplicate Node Found: Moving to next child ^"), this, "addChildre"]))], [])])])]),
        ret(l_document)]).

    
jmethod('JcNameSpaceRequestParams', i, jm_addNameSpace, [l_key, l_value, l_document],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [send(send(send(send(send(new('JcStringMaker', []), jm_append, ["NameSpace key: "]), jm_append, [l_key]), jm_append, [" Value: "]), jm_append, [l_value]), jm_toString, []), this, "addNameSpace"]))], []),
        local(l_nameSpaceRequestParam, new('JcNameSpaceRequestParam', [l_key, l_value])),
        local(l_packageVector, send(l_nameSpaceRequestParam, jm_getPackages, [])),
        local(l_size, send(l_packageVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_packageName, send(l_packageVector, jm_get, [l_index])),
            local(l_packagePropertiesHashMap, send(l_nameSpaceRequestParam, jm_getPackageProperties, [send(l_packageVector, jm_indexOf, [l_packageName])])),
            local(l_rootNode, send(this, jm_getRootNode, [l_packageName, l_packagePropertiesHashMap, l_document])),
            if(cmp(lt, l_index, bin(i, sub, l_size, 1)), [
                ret(send(this, jm_addChildren, [l_document, l_rootNode, l_nameSpaceRequestParam]))], [])]),
        ret(l_document)]).

    
jmethod('JcNameSpaceRequestParams', i, jm_toHashMap, [],
    [nop,
        local(l_document, scall('JcDomDocumentHelper', jm_create, [])),
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_keys, send(send(this, jm_getMap, []), jm_keySet, [])),
        local(l_keyArray, send(l_keys, jm_toArray, [])),
        local(l_keySize, alen(l_keyArray)),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [cat(str("NameSpace Request Size: "), str(send(l_keys, jm_size, []))), this, "toHashMap"]))], []),
        for([local(l_i, 0)], cmp(lt, l_i, l_keySize), [do(pre(l_i, i, 1))], [
            local(l_key, idx(l_keyArray, l_i)),
            local(l_anyType, send(send(this, jm_getMap, []), jm_get, [l_key])),
            local(l_className, send(send(l_anyType, jm_getClass, []), jm_getName, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [cat(str("Request Param Class: "), str(l_className)), this, "toHashMap"]))], []),
            if(isstr(send(send(this, jm_getMap, []), jm_get, [l_key])), [
                local(l_value, send(send(this, jm_getMap, []), jm_get, [l_key])),
                if(cmp(lt, send(l_key, jm_indexOf, [sf('JcNameSpaceRequestParamData', 'NAME')]), 0), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                        do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [cat(str(cat(str(cat(str("Not NameSpace key: "), str(l_key))), str(" Value: "))), str(l_value)), this, "toHashMap()"]))], []),
                    do(send(l_hashMap, jm_put, [rt(newString, [l_key]), rt(newString, [l_value])]))], [
                    set(l_document, send(this, jm_addNameSpace, [rt(newString, [l_key]), rt(newString, [l_value]), l_document]))])], [
                if(isarr(send(send(this, jm_getMap, []), jm_get, [l_key])), [
                local(l_values, send(send(this, jm_getMap, []), jm_get, [l_key])),
                if(cmp(lt, send(l_key, jm_indexOf, [sf('JcNameSpaceRequestParamData', 'NAME')]), 0), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                        do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [cat(str(cat(str(cat(str("Not NameSpace key: "), str(l_key))), str(" Value: "))), str(idx(l_values, 0))), this, "toHashMap()"]))], []),
                    do(send(l_hashMap, jm_put, [rt(newString, [l_key]), rt(newString, [idx(l_values, 0)])]))], [
                    set(l_document, send(this, jm_addNameSpace, [rt(newString, [l_key]), rt(newString, [idx(l_values, 0)]), l_document]))])], [])])]),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            do(send(fld(this, f_logUtil_NameSpaceRequestParams), jm_putF, [cat(str(cat(str(cat(str(cat(str(cat(str("NameSpaceRequestParams: "), str(send(send(this, jm_getMap, []), jm_toString, [])))), str(jesc("\\ntoHashMap(): ")))), str(send(l_hashMap, jm_toString, [])))), str(jesc("\\nDocument Created: ")))), str(scall('JcXmlDocumentHelper', jm_toString, [l_document]))), this, "toHashMap()"]))], []),
        do(send(l_hashMap, jm_put, [sf('JcNameSpaceRequestParamData', 'DOCUMENT'), l_document])),
        ret(l_hashMap)]).

