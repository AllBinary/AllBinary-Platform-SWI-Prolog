% Generated Code Do Not Modify

jclass('JcDomNodeListHelper', 'JObject', [], [], [], 'org.allbinary.data.tree.dom', class).

jmethod('JcDomNodeListHelper', s, jclinit, [],
    [nop]).

jmethod('JcDomNodeListHelper', s, jnew, [],
    [ret(alloc('JcDomNodeListHelper', jinit_JcDomNodeListHelper, [], false))]).

jmethod('JcDomNodeListHelper', i, jinit_JcDomNodeListHelper, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDomNodeListHelper', s, jm_getVector, [l_nodeList],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        local(l_size, send(l_nodeList, jm_getLength, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_vector, jm_add, [scall('JcDomNodeHelper', jm_getTextNodeValue, [send(l_nodeList, jm_item, [l_index])])]))]),
        ret(l_vector)]).

