% Generated Code Do Not Modify

jclass('JcGenericProfileAction', 'JObject', ['JcDomNodeInterface'], [f_logUtil = null, f_name = null, f_genericProfileActionScript = null, f_genericProfileActionJPanel = null], [], 'org.allbinary.input.automation.module.generic.configuration.profile.actions', class).

jmethod('JcGenericProfileAction', s, jclinit, [],
    [nop]).

    
jmethod('JcGenericProfileAction', s, jnew, [l_genericProfileActionJPanel, l_node],
    [ret(alloc('JcGenericProfileAction', jinit_JcGenericProfileAction, [l_genericProfileActionJPanel, l_node], false))]).

jmethod('JcGenericProfileAction', i, jinit_JcGenericProfileAction, [l_genericProfileActionJPanel, l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_actionNameNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcGenericProfileActionData', 'NAME'), send(l_node, jm_getChildNodes, [])])),
        if(ne(l_actionNameNode, null), [
            set(fld(this, f_name), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_actionNameNode]))], [
            throw(new('JcException', ["Profile Action Name Node Null"]))]),
        do(send(this, jm_setGenericProfileActionScript, [new('JcGenericProfileActionScript', [fld(this, f_genericProfileActionJPanel), l_node])]))]).

    
jmethod('JcGenericProfileAction', s, jnew, [l_name],
    [ret(alloc('JcGenericProfileAction', jinit_JcGenericProfileAction, [l_name], false))]).

jmethod('JcGenericProfileAction', i, jinit_JcGenericProfileAction, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_name), l_name),
        do(send(this, jm_setGenericProfileActionScript, [new('JcGenericProfileActionScript', [fld(this, f_genericProfileActionJPanel)])]))]).

    
jmethod('JcGenericProfileAction', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcGenericProfileAction', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcGenericProfileAction', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcGenericProfileActionData', 'NAME'), fld(this, f_name)])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("HashMap: "), str(send(l_hashMap, jm_toString, []))), this, "toHashMap()"])),
        ret(l_hashMap)]).

    
jmethod('JcGenericProfileAction', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, scall('JcModDomHelper', jm_createNodeWithValueNodes, [l_document, sf('JcGenericProfileActionData', 'NAME'), send(this, jm_toHashMap, [])])),
        do(send(l_node, jm_appendChild, [send(send(this, jm_getGenericProfileActionScript, []), jm_toXmlNode, [l_document])])),
        ret(l_node)]).

    
jmethod('JcGenericProfileAction', i, jm_getGenericProfileActionScript, [],
    [nop,
        ret(fld(this, f_genericProfileActionScript))]).

    
jmethod('JcGenericProfileAction', i, jm_setGenericProfileActionScript, [l_genericProfileActionScript],
    [nop,
        set(fld(this, f_genericProfileActionScript), l_genericProfileActionScript)]).

