% Generated Code Do Not Modify

jclass('JcModDomHelper', 'JObject', [], [], [], 'org.allbinary.data.tree.dom', class).

jmethod('JcModDomHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcModDomHelper', s, jnew, [],
    [ret(alloc('JcModDomHelper', jinit_JcModDomHelper, [], false))]).

jmethod('JcModDomHelper', i, jinit_JcModDomHelper, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcModDomHelper', s, jm_createTextNode, [l_document, l_name, l_text],
    [nop,
        local(l_newValueNode, send(l_document, jm_createElement, [l_name])),
        local(l_newValueTextNode, send(l_document, jm_createTextNode, [l_text])),
        do(send(l_newValueNode, jm_appendChild, [l_newValueTextNode])),
        ret(l_newValueNode)]).

    
jmethod('JcModDomHelper', s, jm_createValueNode, [l_document, l_text],
    [nop,
        ret(scall('JcModDomHelper', jm_createTextNode, [l_document, sf('JcDomData', 'VALUE'), l_text]))]).

    
jmethod('JcModDomHelper', s, jm_createNameNode, [l_document, l_text],
    [nop,
        ret(scall('JcModDomHelper', jm_createTextNode, [l_document, sf('JcDomData', 'NAME'), l_text]))]).

    
jmethod('JcModDomHelper', s, jm_createIndexNode, [l_document, l_index],
    [nop,
        ret(scall('JcModDomHelper', jm_createTextNode, [l_document, sf('JcDomData', 'INDEX'), send(l_index, jm_toString, [])]))]).

    
jmethod('JcModDomHelper', s, jm_createNameValueNodes, [l_document, l_elementName, l_nameText, l_valueText],
    [ret(overload(static('JcModDomHelper'), [jm_createNameValueNodes__1, jm_createNameValueNodes__2], [['L:JcDocument', 'T', 'T', 'T'], ['L:JcDocument', 'T', 'T', 'L:JcBasicArrayList']], [l_document, l_elementName, l_nameText, l_valueText]))]).

jmethod('JcModDomHelper', s, jm_createNameValueNodes__1, [l_document, l_elementName, l_nameText, l_valueText],
    [nop,
        local(l_newNode, send(l_document, jm_createElement, [l_elementName])),
        do(send(l_newNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameNode, [l_document, l_nameText])])),
        do(send(l_newNode, jm_appendChild, [scall('JcModDomHelper', jm_createValueNode, [l_document, l_valueText])])),
        ret(l_newNode)]).

    
jmethod('JcModDomHelper', s, jm_createNameValueNodes, [l_document, l_elementNameAndNameText, l_valueText],
    [ret(overload(static('JcModDomHelper'), [jm_createNameValueNodes__1, jm_createNameValueNodes__2, jm_createNameValueNodes__3], [['L:JcDocument', 'T', 'T'], ['L:JcDocument', 'T', 'L:JcHashMap'], ['L:JcDocument', 'L:JcNode', 'L:JcHashMap']], [l_document, l_elementNameAndNameText, l_valueText]))]).

jmethod('JcModDomHelper', s, jm_createNameValueNodes__1, [l_document, l_elementNameAndNameText, l_valueText],
    [nop,
        local(l_newNode, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, l_elementNameAndNameText, l_elementNameAndNameText, l_valueText])),
        ret(l_newNode)]).

    
jmethod('JcModDomHelper', s, jm_createNameValueIndexNodes, [l_document, l_elementNameAndNameText, l_index, l_valueText],
    [ret(overload(static('JcModDomHelper'), [jm_createNameValueIndexNodes__1, jm_createNameValueIndexNodes__2], [['L:JcDocument', 'T', 'I', 'T'], ['L:JcDocument', 'T', 'T', 'L:JcBasicArrayList']], [l_document, l_elementNameAndNameText, l_index, l_valueText]))]).

jmethod('JcModDomHelper', s, jm_createNameValueIndexNodes__1, [l_document, l_elementNameAndNameText, l_index, l_valueText],
    [nop,
        local(l_newNode, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, l_elementNameAndNameText, l_valueText])),
        do(send(l_newNode, jm_appendChild, [scall('JcModDomHelper', jm_createIndexNode, [l_document, l_index])])),
        ret(l_newNode)]).

    
jmethod('JcModDomHelper', s, jm_createNameValueNodes__2, [l_document, l_rootNode, l_hashMap],
    [nop,
        local(l_node, send(l_document, jm_createElement, [l_rootNode])),
        ret(scall('JcModDomHelper', jm_createNameValueNodes, [l_document, l_node, l_hashMap]))]).

    
jmethod('JcModDomHelper', s, jm_createNameValueNodes__3, [l_document, l_node, l_hashMap],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_keySet, send(l_hashMap, jm_keySet, [])),
        local(l_keyArray, send(l_keySet, jm_toArray, [])),
        local(l_size, alen(l_keyArray)),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_objectKey, idx(l_keyArray, l_i)),
            local(l_name, l_objectKey),
            local(l_anyType, send(l_hashMap, jm_get, [l_objectKey])),
            if(eq(l_anyType, null), [
                local(l_value, fld(l_stringUtil, f_EMPTY_STRING)),
                do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, l_name, l_value])]))], [
                if(isstr(l_anyType), [
                local(l_value, send(l_stringUtil, jm_getNonNull, [l_anyType])),
                do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, l_name, l_value])]))], [
                if(inst(l_anyType, 'JcHashMap'), [
                do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, l_name, l_hashMap])]))], [
                throw(new('JcException', [cat(str("HashMap value is the wrong instance and is: "), str(scall('JcClassUtil', jm_viewAll, [l_anyType, fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])))]))])])])]),
        ret(l_node)]).

    
jmethod('JcModDomHelper', s, jm_createNameValueNodes__2, [l_document, l_rootNodeName, l_duplicateNodeName, l_valueVector],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_node, send(l_document, jm_createElement, [l_rootNodeName])),
        local(l_size, send(l_valueVector, jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_value, send(l_stringUtil, jm_getNonNull, [send(l_valueVector, jm_get, [l_i])])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, l_duplicateNodeName, l_value])]))]),
        ret(l_node)]).

    
jmethod('JcModDomHelper', s, jm_createNameValueIndexNodes__2, [l_document, l_rootNodeName, l_duplicateNodeName, l_valueVector],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_node, send(l_document, jm_createElement, [l_rootNodeName])),
        local(l_size, send(l_valueVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_value, send(l_stringUtil, jm_getNonNull, [send(l_valueVector, jm_get, [l_index])])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueIndexNodes, [l_document, l_duplicateNodeName, l_index, l_value])]))]),
        ret(l_node)]).

    
jmethod('JcModDomHelper', s, jm_createNodeWithValueNodes, [l_document, l_rootNode, l_hashMap],
    [ret(overload(static('JcModDomHelper'), [jm_createNodeWithValueNodes__1, jm_createNodeWithValueNodes__2], [['L:JcDocument', 'T', 'L:JcHashMap'], ['L:JcDocument', 'L:JcNode', 'L:JcHashMap']], [l_document, l_rootNode, l_hashMap]))]).

jmethod('JcModDomHelper', s, jm_createNodeWithValueNodes__1, [l_document, l_rootNode, l_hashMap],
    [nop,
        local(l_node, send(l_document, jm_createElement, [l_rootNode])),
        ret(scall('JcModDomHelper', jm_createNodeWithValueNodes, [l_document, l_node, l_hashMap]))]).

    
jmethod('JcModDomHelper', s, jm_createNodeWithValueNodes__2, [l_document, l_node, l_hashMap],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_keySet, send(l_hashMap, jm_keySet, [])),
        local(l_keyArray, send(l_keySet, jm_toArray, [])),
        local(l_size, alen(l_keyArray)),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_name, idx(l_keyArray, l_i)),
            local(l_anyType, send(l_hashMap, jm_get, [l_name])),
            local(l_value, send(l_stringUtil, jm_getNonNull, [l_anyType])),
            do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createTextNode, [l_document, l_name, l_value])]))]),
        ret(l_node)]).

