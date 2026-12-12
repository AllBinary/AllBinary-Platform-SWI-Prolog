% Generated Code Do Not Modify

jclass('JcDomNodeHelper', 'JObject', [], [], [], 'org.allbinary.data.tree.dom', class).

jmethod('JcDomNodeHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcDomNodeHelper', s, jnew, [],
    [ret(alloc('JcDomNodeHelper', jinit_JcDomNodeHelper, [], false))]).

jmethod('JcDomNodeHelper', i, jinit_JcDomNodeHelper, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDomNodeHelper', s, jm_getFirstChildElement, [l_parentNode],
    [nop,
        local(l_node, send(l_parentNode, jm_getFirstChild, [])),
        if(and(ne(l_node, null), ne(send(l_node, jm_getNodeType, []), sf('JcNode', 'ELEMENT_NODE'))), [
            local(l_nodeList, send(l_parentNode, jm_getChildNodes, [])),
            for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
                set(l_node, send(l_nodeList, jm_item, [l_index])),
                if(eq(send(l_node, jm_getNodeType, []), 1), [
                    break], [])])], []),
        ret(l_node)]).

    
jmethod('JcDomNodeHelper', s, jm_getTextNodeValue, [l_node],
    [nop,
        local(l_nodeTextNode, send(l_node, jm_getFirstChild, [])),
        if(ne(l_nodeTextNode, null), [
            ret(send(l_nodeTextNode, jm_getNodeValue, []))], [
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))])]).

    
jmethod('JcDomNodeHelper', s, jm_getTextNodeValue, [l_nodeName, l_nodeList],
    [nop,
        local(l_node, scall('JcDomSearchHelper', jm_getNode, [l_nodeName, l_nodeList])),
        ret(scall('JcDomNodeHelper', jm_getTextNodeValue, [l_node]))]).

    
jmethod('JcDomNodeHelper', s, jm_getTextNodesValue, [l_node],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_nodeList, send(l_node, jm_getChildNodes, [])),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_nodeTextNode, send(l_nodeList, jm_item, [l_index])),
            if(eq(send(l_nodeTextNode, jm_getNodeType, []), sf('JcNode', 'TEXT_NODE')), [
                if(ne(l_nodeTextNode, null), [
                    do(send(l_stringBuffer, jm_append, [send(l_nodeTextNode, jm_getNodeValue, [])]))], [])], [])]),
        ret(send(l_stringBuffer, jm_toString, []))]).

