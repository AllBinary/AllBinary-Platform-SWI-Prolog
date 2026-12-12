% Generated Code Do Not Modify

jclass('JcDomSearchHelper', 'JObject', [], [], [], 'org.allbinary.data.tree.dom', class).

jmethod('JcDomSearchHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcDomSearchHelper', s, jnew, [],
    [ret(alloc('JcDomSearchHelper', jinit_JcDomSearchHelper, [], false))]).

jmethod('JcDomSearchHelper', i, jinit_JcDomSearchHelper, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDomSearchHelper', s, jm_getNodeNoThrow, [l_nodeName, l_nodeList],
    [nop,
        local(l_numberOfNodes, send(l_nodeList, jm_getLength, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_numberOfNodes), [do(pre(l_index, i, 1))], [
            local(l_node, send(l_nodeList, jm_item, [l_index])),
            if(eq(send(send(l_node, jm_getNodeName, []), jm_compareTo, [l_nodeName]), 0), [
                ret(l_node)], [])]),
        ret(null)]).

    
jmethod('JcDomSearchHelper', s, jm_getNode, [l_nodeName, l_nodeList],
    [nop,
        local(l_node, scall('JcDomSearchHelper', jm_getNodeNoThrow, [l_nodeName, l_nodeList])),
        if(ne(l_node, null), [
            ret(l_node)], [
            throw(new('JcException', [cat(str(l_nodeName), str(" Node Not Found in search"))]))])]).

    
jmethod('JcDomSearchHelper', s, jm_getChildNodeList, [l_nodeName, l_nodeList],
    [nop,
        local(l_node, scall('JcDomSearchHelper', jm_getNode, [l_nodeName, l_nodeList])),
        ret(send(l_node, jm_getChildNodes, []))]).

    
jmethod('JcDomSearchHelper', s, jm_getAllNodes, [l_nodeName, l_nodeList],
    [nop,
        local(l_vector, scall('JcDomSearchHelper', jm_getAllNodesNoThrow, [l_nodeName, l_nodeList])),
        if(eq(l_vector, null), [
            throw(new('JcException', [cat(str(l_nodeName), str(" Node Not Found in search"))]))], [
            ret(l_vector)])]).

    
jmethod('JcDomSearchHelper', s, jm_getAllNodesNoThrow, [l_nodeName, l_nodeList],
    [nop,
        local(l_nodeVector, new('JcBasicArrayListD', [])),
        local(l_numberOfNodes, send(l_nodeList, jm_getLength, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_numberOfNodes), [do(pre(l_index, i, 1))], [
            local(l_node, send(l_nodeList, jm_item, [l_index])),
            if(eq(send(send(l_node, jm_getNodeName, []), jm_compareTo, [l_nodeName]), 0), [
                do(send(l_nodeVector, jm_add, [l_node]))], [])]),
        ret(l_nodeVector)]).

