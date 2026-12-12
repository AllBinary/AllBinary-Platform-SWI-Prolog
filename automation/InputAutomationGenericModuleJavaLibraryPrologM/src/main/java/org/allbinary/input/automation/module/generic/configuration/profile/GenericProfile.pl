% Generated Code Do Not Modify

jclass('JcGenericProfile', 'JObject', [], [f_logUtil = null, f_name = null, f_vector = null, f_genericProfileActions = null], [], 'org.allbinary.input.automation.module.generic.configuration.profile', class).

jmethod('JcGenericProfile', s, jclinit, [],
    [nop]).

    
jmethod('JcGenericProfile', s, jnew, [l_node],
    [ret(alloc('JcGenericProfile', jinit_JcGenericProfile, [l_node], false))]).

jmethod('JcGenericProfile', i, jinit_JcGenericProfile, [l_node],
    [ret(overload(this, [jinit_JcGenericProfile__1, jinit_JcGenericProfile__2], [['L:JcNode'], ['T']], [l_node]))]).

jmethod('JcGenericProfile', i, jinit_JcGenericProfile__1, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setName, [scall('JcDomNodeHelper', jm_getTextNodeValue, [l_node])])),
        set(fld(this, f_vector), new('JcBasicArrayListD', [])),
        local(l_nodeList, send(l_node, jm_getChildNodes, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("Name: "), str(send(this, jm_getName, [])))), str(" Child Nodes: "))), str(send(l_nodeList, jm_getLength, []))), this, "Contructor"])),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_profileNode, send(l_nodeList, jm_item, [l_index])),
            if(eq(send(send(l_profileNode, jm_getNodeName, []), jm_compareTo, [sf('JcGenericProfileDataWorkerData', 'NAME')]), 0), [
                local(l_genericProfileDataWorkerType, scall('JcGenericProfileDataWorkerType', jm_getInstance, [l_profileNode])),
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Adding GenericProfileDataWorkerType: "), str(send(l_genericProfileDataWorkerType, jm_toString, []))), this, "Contructor"])),
                do(send(fld(this, f_vector), jm_add, [l_genericProfileDataWorkerType]))], [])])]).

    
jmethod('JcGenericProfile', i, jinit_JcGenericProfile__2, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setName, [l_name])),
        set(fld(this, f_vector), new('JcBasicArrayListD', []))]).

    
jmethod('JcGenericProfile', i, jm_getGenericProfileDataWorkerTypeVector, [],
    [nop,
        ret(fld(this, f_vector))]).

    
jmethod('JcGenericProfile', i, jm_add, [l_genericProfileDataWorkerType],
    [nop,
        if(not(send(fld(this, f_vector), jm_contains, [l_genericProfileDataWorkerType])), [
            do(send(fld(this, f_vector), jm_add, [l_genericProfileDataWorkerType]))], [])]).

    
jmethod('JcGenericProfile', i, jm_remove, [l_genericProfileDataWorkerType],
    [nop,
        do(send(fld(this, f_vector), jm_remove, [l_genericProfileDataWorkerType]))]).

    
jmethod('JcGenericProfile', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, scall('JcModDomHelper', jm_createTextNode, [l_document, sf('JcGenericProfileData', 'NAME'), fld(this, f_name)])),
        local(l_size, send(fld(this, f_vector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_genericProfileDataWorkerType, send(fld(this, f_vector), jm_get, [l_index])),
            do(send(l_node, jm_appendChild, [send(l_genericProfileDataWorkerType, jm_toXmlNode, [l_document])]))]),
        ret(l_node)]).

    
jmethod('JcGenericProfile', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcGenericProfile', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcGenericProfile', i, jm_getGenericProfileActions, [],
    [nop,
        ret(fld(this, f_genericProfileActions))]).

    
jmethod('JcGenericProfile', i, jm_setGenericProfileActions, [l_genericProfileActions],
    [nop,
        set(fld(this, f_genericProfileActions), l_genericProfileActions)]).

