% Generated Code Do Not Modify

jclass('JcImageTypes', 'JObject', [], [f_vector = null], [], 'org.allbinary.input.automation.module.actions.script.condition.processors.output', class).

jmethod('JcImageTypes', s, jclinit, [],
    [nop]).

    
jmethod('JcImageTypes', s, jnew, [],
    [ret(alloc('JcImageTypes', jinit_JcImageTypes, [], false))]).

jmethod('JcImageTypes', i, jinit_JcImageTypes, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_vector), new('JcBasicArrayListD', []))]).

    
jmethod('JcImageTypes', s, jnew, [l_node],
    [ret(alloc('JcImageTypes', jinit_JcImageTypes, [l_node], false))]).

jmethod('JcImageTypes', i, jinit_JcImageTypes, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_vector), new('JcBasicArrayListD', [])),
        local(l_nodeList, send(l_node, jm_getChildNodes, [])),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_childNode, send(l_nodeList, jm_item, [l_index])),
            if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcImageActionScriptOutputData', 'TYPE')]), 0), [
                local(l_nextImageTypeString, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                do(send(send(this, jm_getVector, []), jm_add, [scall('JcInputImageType', jm_getInstance, [l_nextImageTypeString])]))], [
                throw(new('JcException', ["ImageTypes Unknown Node"]))])])]).

    
jmethod('JcImageTypes', s, jm_valueOf, [l_anyType],
    [nop,
        local(l_imageTypes, new('JcImageTypes', [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_anyType)), [do(pre(l_index, i, 1))], [
            local(l_imageType, scall('JcInputImageType', jm_getInstance, [idx(l_anyType, l_index)])),
            do(send(send(l_imageTypes, jm_getVector, []), jm_add, [l_imageType]))]),
        ret(l_imageTypes)]).

    
jmethod('JcImageTypes', i, jm_getVector, [],
    [nop,
        ret(fld(this, f_vector))]).

    
jmethod('JcImageTypes', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_newNode, send(l_document, jm_createElement, [sf('JcImageActionScriptOutputData', 'TYPES')])),
        local(l_size, send(fld(this, f_vector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_imageType, send(fld(this, f_vector), jm_get, [l_index])),
            do(send(l_newNode, jm_appendChild, [scall('JcModDomHelper', jm_createTextNode, [l_document, sf('JcImageActionScriptOutputData', 'TYPE'), send(l_imageType, jm_getName, [])])]))]),
        ret(l_newNode)]).

    
jmethod('JcImageTypes', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["ImageTypes: "])),
        local(l_size, send(fld(this, f_vector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_imageType, send(fld(this, f_vector), jm_get, [l_index])),
            do(send(l_stringBuffer, jm_append, [send(l_imageType, jm_getName, [])])),
            if(cmp(lt, l_index, bin(i, sub, l_size, 1)), [
                do(send(l_stringBuffer, jm_append, [", "]))], [])]),
        ret(send(l_stringBuffer, jm_toString, []))]).

