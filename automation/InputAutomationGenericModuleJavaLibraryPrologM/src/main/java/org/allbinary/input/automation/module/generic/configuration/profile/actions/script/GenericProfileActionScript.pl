% Generated Code Do Not Modify

jclass('JcGenericProfileActionScript', 'JcDefaultMutableTreeNode', ['JcProfileActionScriptNodeInterface'], [f_logUtil = null, f_commonStrings = null, f_genericProfileActionJPanel = null, f_profileActionConditionInterfaceVector = null], ['NAME' = null], 'org.allbinary.input.automation.module.generic.configuration.profile.actions.script', class).

jmethod('JcGenericProfileActionScript', s, jclinit, [],
    [nop,
        do(scall('JcDefaultMutableTreeNode', jclinit, [])),
        set(sf('JcGenericProfileActionScript', 'NAME'), "Root")]).

    
jmethod('JcGenericProfileActionScript', s, jnew, [l_genericProfileActionJPanel, l_node],
    [ret(alloc('JcGenericProfileActionScript', jinit_JcGenericProfileActionScript, [l_genericProfileActionJPanel, l_node], false))]).

jmethod('JcGenericProfileActionScript', i, jinit_JcGenericProfileActionScript, [l_genericProfileActionJPanel, l_node],
    [nop,
        do(nv(this, 'JcDefaultMutableTreeNode', jinit_JcDefaultMutableTreeNode, [sf('JcGenericProfileActionScript', 'NAME')])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_genericProfileActionJPanel), l_genericProfileActionJPanel),
        do(send(this, jm_setProfileActionConditionInterfaceVector, [new('JcBasicArrayListD', [])])),
        local(l_actionScriptNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcGenericProfileActionData', 'SCRIPT'), send(l_node, jm_getChildNodes, [])])),
        if(ne(l_actionScriptNode, null), [
            local(l_nodeList, send(l_actionScriptNode, jm_getChildNodes, [])),
            for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
                local(l_actionConditionNode, send(l_nodeList, jm_item, [l_index])),
                if(eq(send(l_actionConditionNode, jm_getNodeType, []), sf('JcNode', 'ELEMENT_NODE')), [
                    do(send(this, jm_addCondition, [scall('JcProfileActionScriptConditionFactory', jm_getInstance, [l_actionConditionNode])]))], [])])], [
            throw(new('JcException', ["Profile Action Script Node Null"]))])]).

    
jmethod('JcGenericProfileActionScript', s, jnew, [l_genericProfileActionJPanel],
    [ret(alloc('JcGenericProfileActionScript', jinit_JcGenericProfileActionScript, [l_genericProfileActionJPanel], false))]).

jmethod('JcGenericProfileActionScript', i, jinit_JcGenericProfileActionScript, [l_genericProfileActionJPanel],
    [nop,
        do(nv(this, 'JcDefaultMutableTreeNode', jinit_JcDefaultMutableTreeNode, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_genericProfileActionJPanel), l_genericProfileActionJPanel),
        do(send(this, jm_setProfileActionConditionInterfaceVector, [new('JcBasicArrayListD', [])]))]).

    
jmethod('JcGenericProfileActionScript', i, jm_addCondition, [l_profileActionScriptNodeInterface],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "addCondition"])),
        do(send(send(this, jm_getProfileActionConditionInterfaceVector, []), jm_add, [l_profileActionScriptNodeInterface])),
        do(send(this, jm_add, [l_profileActionScriptNodeInterface]))]).

    
jmethod('JcGenericProfileActionScript', i, jm_removeCondition, [l_profileActionScriptNodeInterface],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "removeCondition"])),
        do(send(send(this, jm_getProfileActionConditionInterfaceVector, []), jm_remove, [l_profileActionScriptNodeInterface])),
        do(send(this, jm_remove, [l_profileActionScriptNodeInterface]))]).

    
jmethod('JcGenericProfileActionScript', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("HashMap: "), str(send(l_hashMap, jm_toString, []))), this, "toHashMap()"])),
        ret(l_hashMap)]).

    
jmethod('JcGenericProfileActionScript', i, jm_getProfileActionConditionInterfaceVector, [],
    [nop,
        ret(fld(this, f_profileActionConditionInterfaceVector))]).

    
jmethod('JcGenericProfileActionScript', i, jm_setProfileActionConditionInterfaceVector, [l_profileActionConditionInterfaceVector],
    [nop,
        set(fld(this, f_profileActionConditionInterfaceVector), l_profileActionConditionInterfaceVector)]).

    
jmethod('JcGenericProfileActionScript', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [sf('JcGenericProfileActionData', 'SCRIPT')])),
        local(l_vector, send(this, jm_getProfileActionConditionInterfaceVector, [])),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_profileActionConditionInterface, send(l_vector, jm_get, [l_index])),
            do(send(l_node, jm_appendChild, [send(l_profileActionConditionInterface, jm_toXmlNode, [l_document])]))]),
        ret(l_node)]).

