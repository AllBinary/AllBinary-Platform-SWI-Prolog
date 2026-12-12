% Generated Code Do Not Modify

jclass('JcDomHelper', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.dom', class).

jmethod('JcDomHelper', s, jclinit, [],
    [nop,
        set(sf('JcDomHelper', 'instance'), new('JcDomHelper', []))]).

    
jmethod('JcDomHelper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDomHelper', 'instance'))]).

    
jmethod('JcDomHelper', s, jnew, [],
    [ret(alloc('JcDomHelper', jinit_JcDomHelper, [], false))]).

jmethod('JcDomHelper', i, jinit_JcDomHelper, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcDomHelper', i, jm_createDocument, [],
    [nop,
        try([
            local(l_factory, scall('JcDocumentBuilderFactory', jm_newInstance, [])),
            local(l_builder, send(l_factory, jm_newDocumentBuilder, [])),
            local(l_document, send(l_builder, jm_newDocument, [])),
            ret(l_document)], [c(['JcException'], l_e, [
            ret(null)])], none)]).

    
jmethod('JcDomHelper', i, jm_createDocument, [l_xmlFile],
    [nop,
        try([
            local(l_factory, scall('JcDocumentBuilderFactory', jm_newInstance, [])),
            local(l_builder, send(l_factory, jm_newDocumentBuilder, [])),
            local(l_document, send(l_builder, jm_parse, [l_xmlFile])),
            ret(l_document)], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcDomHelper', i, jm_toString, [l_document],
    [nop,
        try([
            local(l_domSource, new('JcDOMSource', [l_document])),
            local(l_byteArrayOutputStream, new('JcByteArrayOutputStream', [])),
            local(l_streamResult, new('JcStreamResult', [l_byteArrayOutputStream])),
            local(l_copyTransformerFactory, scall('JcTransformerFactory', jm_newInstance, [])),
            local(l_copyTransformer, send(l_copyTransformerFactory, jm_newTransformer, [])),
            do(send(l_copyTransformer, jm_transform, [l_domSource, l_streamResult])),
            ret(send(l_byteArrayOutputStream, jm_toString, []))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcDomHelper', i, jm_save, [l_file, l_document],
    [nop,
        try([
            local(l_copyTransformerFactory, scall('JcTransformerFactory', jm_newInstance, [])),
            local(l_copyTransformer, send(l_copyTransformerFactory, jm_newTransformer, [])),
            local(l_domSource, new('JcDOMSource', [l_document])),
            do(send(l_file, jm_createNewFile, [])),
            local(l_streamResult, new('JcStreamResult', [l_file])),
            do(send(l_copyTransformer, jm_transform, [l_domSource, l_streamResult]))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcDomHelper', i, jm_getChildNodeList, [l_nodeName, l_nodeList],
    [nop,
        local(l_numberOfNodes, send(l_nodeList, jm_getLength, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_numberOfNodes), [do(pre(l_index, i, 1))], [
            local(l_node, send(l_nodeList, jm_item, [l_index])),
            if(eq(send(send(l_node, jm_getNodeName, []), jm_compareTo, [l_nodeName]), 0), [
                ret(send(l_node, jm_getChildNodes, []))], [])]),
        throw(new('JcException', [cat(str(l_nodeName), str(" Node Not Found"))]))]).

    
jmethod('JcDomHelper', i, jm_getChildrenWithoutTextNodes, [l_nodeName, l_nodeList],
    [nop,
        local(l_list, new('JcBasicArrayListD', [])),
        local(l_childNodeList, send(this, jm_getChildNodeList, [l_nodeName, l_nodeList])),
        local(l_numberOfChildren, send(l_childNodeList, jm_getLength, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_numberOfChildren), [do(pre(l_index, i, 1))], [
            local(l_node, send(l_childNodeList, jm_item, [l_index])),
            if(ne(send(l_node, jm_getNodeType, []), sf('JcNode', 'TEXT_NODE')), [
                do(send(l_list, jm_add, [l_node]))], [])]),
        ret(l_list)]).

    
jmethod('JcDomHelper', i, jm_getWithoutTextNodes, [l_nodeList],
    [nop,
        local(l_list, new('JcBasicArrayListD', [])),
        local(l_numberOfChildren, send(l_nodeList, jm_getLength, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_numberOfChildren), [do(pre(l_index, i, 1))], [
            local(l_node, send(l_nodeList, jm_item, [l_index])),
            if(ne(send(l_node, jm_getNodeType, []), sf('JcNode', 'TEXT_NODE')), [
                do(send(l_list, jm_add, [l_node]))], [])]),
        ret(l_list)]).

    
jmethod('JcDomHelper', i, jm_searchNodeList, [l_nodeName, l_nodeList],
    [ret(overload(this, [jm_searchNodeList__1, jm_searchNodeList__2], [['T', 'L:JcNodeList'], ['T', 'L:JcBasicArrayList']], [l_nodeName, l_nodeList]))]).

jmethod('JcDomHelper', i, jm_searchNodeList__1, [l_nodeName, l_nodeList],
    [nop,
        local(l_numberOfNodes, send(l_nodeList, jm_getLength, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_numberOfNodes), [do(pre(l_index, i, 1))], [
            local(l_node, send(l_nodeList, jm_item, [l_index])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("NodeName: "), str(send(l_node, jm_getNodeName, []))), this, "searchNodeList"])),
            if(eq(send(send(l_node, jm_getNodeName, []), jm_compareTo, [l_nodeName]), 0), [
                ret(l_node)], [])]),
        throw(new('JcException', [cat(str(l_nodeName), str(" Node Not Found in search"))]))]).

    
jmethod('JcDomHelper', i, jm_searchNodeList__2, [l_nodeName, l_nodeList],
    [nop,
        local(l_numberOfNodes, send(l_nodeList, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_numberOfNodes), [do(pre(l_index, i, 1))], [
            local(l_node, send(l_nodeList, jm_get, [l_index])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("NodeName: "), str(send(l_node, jm_getNodeName, []))), this, "searchNodeList"])),
            if(eq(send(send(l_node, jm_getNodeName, []), jm_compareTo, [l_nodeName]), 0), [
                ret(l_node)], [])]),
        throw(new('JcException', [cat(str(l_nodeName), str(" Node Not Found in search"))]))]).

