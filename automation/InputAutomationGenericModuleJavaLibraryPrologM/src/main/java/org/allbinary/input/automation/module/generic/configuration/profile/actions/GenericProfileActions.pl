% Generated Code Do Not Modify

jclass('JcGenericProfileActions', 'JObject', ['JcDomNodeInterface', 'JcDomDocumentMappingInterface'], [f_logUtil = null, f_commonFileStrings = null, f_name = null, f_genericProfileActionsJPanel = null, f_actionsDefaultListModelHelper = null, f_hashMap = null], ['DEFAULT_PROFILE_ACTIONS_PATH' = null], 'org.allbinary.input.automation.module.generic.configuration.profile.actions', class).

jmethod('JcGenericProfileActions', s, jclinit, [],
    [nop,
        set(sf('JcGenericProfileActions', 'DEFAULT_PROFILE_ACTIONS_PATH'), cat(str(sf('JcGenericProfiles', 'DEFAULT_PROFILES_PATH')), str("actions/")))]).

    
jmethod('JcGenericProfileActions', s, jnew, [l_genericProfileActionsJPanel, l_name],
    [ret(alloc('JcGenericProfileActions', jinit_JcGenericProfileActions, [l_genericProfileActionsJPanel, l_name], false))]).

jmethod('JcGenericProfileActions', i, jinit_JcGenericProfileActions, [l_genericProfileActionsJPanel, l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonFileStrings), scall('JcCommonDataFileStrings', jm_getInstance, [])),
        do(send(this, jm_setName, [l_name])),
        do(send(this, jm_init, [l_genericProfileActionsJPanel])),
        do(send(this, jm_load, []))]).

    
jmethod('JcGenericProfileActions', s, jnew, [l_genericProfileActionsJPanel, l_abPath, l_name],
    [ret(alloc('JcGenericProfileActions', jinit_JcGenericProfileActions, [l_genericProfileActionsJPanel, l_abPath, l_name], false))]).

jmethod('JcGenericProfileActions', i, jinit_JcGenericProfileActions, [l_genericProfileActionsJPanel, l_abPath, l_name],
    [ret(overload(this, [jinit_JcGenericProfileActions__1, jinit_JcGenericProfileActions__2], [['L:JcGenericProfileActionsJPanel', 'L:JcAbPath', 'T'], ['L:JcGenericProfileActionsJPanel', 'L:JcFileInputStream', 'T']], [l_genericProfileActionsJPanel, l_abPath, l_name]))]).

jmethod('JcGenericProfileActions', i, jinit_JcGenericProfileActions__1, [l_genericProfileActionsJPanel, l_abPath, l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonFileStrings), scall('JcCommonDataFileStrings', jm_getInstance, [])),
        do(send(this, jm_setName, [l_name])),
        do(send(this, jm_init, [l_genericProfileActionsJPanel])),
        do(send(this, jm_load, []))]).

    
jmethod('JcGenericProfileActions', i, jinit_JcGenericProfileActions__2, [l_genericProfileActionsJPanel, l_fileInputStream, l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonFileStrings), scall('JcCommonDataFileStrings', jm_getInstance, [])),
        do(send(this, jm_setName, [l_name])),
        do(send(this, jm_init, [l_genericProfileActionsJPanel])),
        do(send(this, jm_fileInit, [l_fileInputStream]))]).

    
jmethod('JcGenericProfileActions', i, jm_init, [l_genericProfileActionsJPanel],
    [nop,
        do(send(this, jm_setGenericProfileActionsJPanel, [l_genericProfileActionsJPanel])),
        set(fld(this, f_actionsDefaultListModelHelper), new('JcDefaultListModelHelper', [])),
        do(send(this, jm_setHashMap, [new('JcHashMap', [])]))]).

    
jmethod('JcGenericProfileActions', i, jm_save, [],
    [nop,
        local(l_idFile, new('JcFileOutputStream', [cat(str(cat(str(sf('JcGenericProfileActions', 'DEFAULT_PROFILE_ACTIONS_PATH')), str(send(this, jm_getName, [])))), str(fld(fld(this, f_commonFileStrings), f__XML)))])),
        local(l_idOutData, new('JcDataOutputStream', [l_idFile])),
        do(send(l_idOutData, jm_writeBytes, [scall('JcXmlDocumentHelper', jm_toString, [send(this, jm_toXmlDoc, [])])]))]).

    
jmethod('JcGenericProfileActions', i, jm_getFile, [l_name],
    [nop,
        local(l_fileName, cat(str(cat(str(sf('JcGenericProfileActions', 'DEFAULT_PROFILE_ACTIONS_PATH')), str(l_name))), str(fld(fld(this, f_commonFileStrings), f__XML)))),
        ret(new('JcFile', [l_fileName]))]).

    
jmethod('JcGenericProfileActions', i, jm_load, [],
    [nop,
        local(l_file, send(this, jm_getFile, [send(this, jm_getName, [])])),
        if(send(l_file, jm_isFile, []), [
            local(l_idFile, new('JcFileInputStream', [l_file])),
            do(send(this, jm_fileInit, [l_idFile]))], [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("No Profile: "), str(send(l_file, jm_getAbsolutePath, []))), this, "Contructor"]))])]).

    
jmethod('JcGenericProfileActions', i, jm_fileInit, [l_fileInputStream],
    [nop,
        local(l_bytes, newarr([100000], 0)),
        local(l_length, send(l_fileInputStream, jm_read, [l_bytes])),
        local(l_data, rt(newString, [l_bytes])),
        local(l_endIndex, sendh(l_data, jm_lastIndexOf, [62], ['C'])),
        local(l_document, scall('JcDomDocumentHelper', jm_create, [send(l_data, jm_substring, [0, bin(i, add, l_endIndex, 1)])])),
        local(l_nameNodeList, send(l_document, jm_getElementsByTagName, [sf('JcGenericProfileActionsData', 'NAME')])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Number Of Profiles Specified: "), str(send(l_nameNodeList, jm_getLength, []))), this, "Contructor"])),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_nameNodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_node, send(l_nameNodeList, jm_item, [l_index])),
            local(l_nodeList, send(l_node, jm_getChildNodes, [])),
            if(ne(l_nodeList, null), [
                do(send(this, jm_initActions, [l_nodeList]))], [
                throw(new('JcException', [cat(str(sf('JcGenericProfileActionData', 'NAME')), str(" Name Node Node Children"))]))])]),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str("Loaded: "), str(send(send(this, jm_getHashMap, []), jm_size, [])))), str(" Configuration Profile Action(s)")), this, "Contructor"])),
        do(send(send(this, jm_getDefaultListModelHelper, []), jm_initDefaultModelList, []))]).

    
jmethod('JcGenericProfileActions', i, jm_initActions, [l_nodeList],
    [nop,
        for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_actionNode, send(l_nodeList, jm_item, [l_index])),
            if(ne(l_actionNode, null), [
                local(l_genericConfigurationProfileAction, new('JcGenericProfileAction', [send(send(this, jm_getGenericProfileActionsJPanel, []), jm_getGenericProfileActionJPanel, []), l_actionNode])),
                do(send(send(this, jm_getHashMap, []), jm_put, [send(l_genericConfigurationProfileAction, jm_getName, []), l_genericConfigurationProfileAction])),
                do(send(send(this, jm_getDefaultListModelHelper, []), jm_add, [send(l_genericConfigurationProfileAction, jm_getName, [])]))], [
                throw(new('JcException', [cat(str(sf('JcGenericProfileActionData', 'NAME')), str(" Node Null"))]))])])]).

    
jmethod('JcGenericProfileActions', i, jm_getDefaultListModelHelper, [],
    [nop,
        ret(fld(this, f_actionsDefaultListModelHelper))]).

    
jmethod('JcGenericProfileActions', i, jm_getAction, [l_string],
    [nop,
        ret(send(send(this, jm_getHashMap, []), jm_get, [l_string]))]).

    
jmethod('JcGenericProfileActions', i, jm_add, [l_name],
    [nop,
        local(l_genericProfileAction, new('JcGenericProfileAction', [l_name])),
        do(send(send(this, jm_getHashMap, []), jm_put, [send(l_genericProfileAction, jm_getName, []), l_genericProfileAction])),
        do(send(send(this, jm_getDefaultListModelHelper, []), jm_add, [send(l_genericProfileAction, jm_getName, [])])),
        do(send(send(this, jm_getDefaultListModelHelper, []), jm_initDefaultModelList, [])),
        do(send(this, jm_save, []))]).

    
jmethod('JcGenericProfileActions', i, jm_remove, [l_name],
    [nop,
        do(send(send(this, jm_getHashMap, []), jm_remove, [l_name])),
        do(send(send(this, jm_getDefaultListModelHelper, []), jm_remove, [l_name])),
        do(send(send(this, jm_getDefaultListModelHelper, []), jm_initDefaultModelList, [])),
        do(send(this, jm_save, []))]).

    
jmethod('JcGenericProfileActions', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("HashMap: "), str(send(l_hashMap, jm_toString, []))), this, "toHashMap()"])),
        ret(l_hashMap)]).

    
jmethod('JcGenericProfileActions', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [sf('JcGenericProfileActionsData', 'NAME')])),
        local(l_set, send(send(this, jm_getHashMap, []), jm_keySet, [])),
        local(l_actionNameArray, send(l_set, jm_toArray, [])),
        local(l_size, alen(l_actionNameArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_nextActionName, idx(l_actionNameArray, l_index)),
            local(l_nextGenericProfileAction, send(this, jm_getAction, [l_nextActionName])),
            do(send(l_node, jm_appendChild, [send(l_nextGenericProfileAction, jm_toXmlNode, [l_document])]))]),
        ret(l_node)]).

    
jmethod('JcGenericProfileActions', i, jm_toXmlDoc, [],
    [nop,
        local(l_document, scall('JcDomDocumentHelper', jm_create, [])),
        local(l_node, send(this, jm_toXmlNode, [l_document])),
        do(send(l_document, jm_appendChild, [l_node])),
        ret(l_document)]).

    
jmethod('JcGenericProfileActions', i, jm_getGenericProfileActionsJPanel, [],
    [nop,
        ret(fld(this, f_genericProfileActionsJPanel))]).

    
jmethod('JcGenericProfileActions', i, jm_setGenericProfileActionsJPanel, [l_genericProfileActionsJPanel],
    [nop,
        set(fld(this, f_genericProfileActionsJPanel), l_genericProfileActionsJPanel)]).

    
jmethod('JcGenericProfileActions', i, jm_getHashMap, [],
    [nop,
        ret(fld(this, f_hashMap))]).

    
jmethod('JcGenericProfileActions', i, jm_setHashMap, [l_hashMap],
    [nop,
        set(fld(this, f_hashMap), l_hashMap)]).

    
jmethod('JcGenericProfileActions', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcGenericProfileActions', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

