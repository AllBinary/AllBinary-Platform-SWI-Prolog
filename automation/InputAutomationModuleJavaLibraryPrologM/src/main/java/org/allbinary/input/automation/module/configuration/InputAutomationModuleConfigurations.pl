% Generated Code Do Not Modify

jclass('JcInputAutomationModuleConfigurations', 'JObject', [], [f_logUtil = null, f_hashMap = null], [], 'org.allbinary.input.automation.module.configuration', class).

jmethod('JcInputAutomationModuleConfigurations', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationModuleConfigurations', s, jnew, [l_abeClientInformation, l_file],
    [ret(alloc('JcInputAutomationModuleConfigurations', jinit_JcInputAutomationModuleConfigurations, [l_abeClientInformation, l_file], false))]).

jmethod('JcInputAutomationModuleConfigurations', i, jinit_JcInputAutomationModuleConfigurations, [l_abeClientInformation, l_file],
    [ret(overload(this, [jinit_JcInputAutomationModuleConfigurations__1, jinit_JcInputAutomationModuleConfigurations__2], [['L:JcAbeClientInformationInterface', 'L:JcFile'], ['L:JcAbeClientInformationInterface', 'L:JcDocument']], [l_abeClientInformation, l_file]))]).

jmethod('JcInputAutomationModuleConfigurations', i, jinit_JcInputAutomationModuleConfigurations__1, [l_abeClientInformation, l_file],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setHashMap, [new('JcHashMap', [])])),
        local(l_bytes, newarr([100000], 0)),
        local(l_idFile, new('JcFileInputStream', [l_file])),
        local(l_length, send(l_idFile, jm_read, [l_bytes])),
        local(l_data, rt(newString, [l_bytes])),
        local(l_endIndex, sendh(l_data, jm_lastIndexOf, [62], ['C'])),
        local(l_document, scall('JcDomDocumentHelper', jm_create, [send(l_data, jm_substring, [0, bin(i, add, l_endIndex, 1)])])),
        local(l_nodeList, send(l_document, jm_getElementsByTagName, [sf('JcNewInputAutomationModulesData', 'NAME')])),
        if(cmp(gt, send(l_nodeList, jm_getLength, []), 0), [
            local(l_nameNodeList, send(l_document, jm_getElementsByTagName, [sf('JcInputAutomationModuleData', 'NAME')])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Number Of Module(s) Specified: "), str(send(l_nameNodeList, jm_getLength, []))), this, "Contructor"])),
            for([local(l_index, 0)], cmp(lt, l_index, send(l_nameNodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
                local(l_node, send(l_nameNodeList, jm_item, [l_index])),
                do(send(this, jm_add, [new('JcInputAutomationModuleConfiguration', [l_abeClientInformation, l_node])]))])], [])]).

    
jmethod('JcInputAutomationModuleConfigurations', i, jinit_JcInputAutomationModuleConfigurations__2, [l_abeClientInformation, l_document],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setHashMap, [new('JcHashMap', [])])),
        local(l_nameNodeList, send(l_document, jm_getElementsByTagName, [sf('JcInputAutomationModuleData', 'NAME')])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Number Of Module(s) Specified: "), str(send(l_nameNodeList, jm_getLength, []))), this, "Contructor"])),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_nameNodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_node, send(l_nameNodeList, jm_item, [l_index])),
            do(send(this, jm_add, [new('JcInputAutomationModuleConfiguration', [l_abeClientInformation, l_node])]))])]).

    
jmethod('JcInputAutomationModuleConfigurations', s, jnew, [l_inputAutomationModuleConfigurationList],
    [ret(alloc('JcInputAutomationModuleConfigurations', jinit_JcInputAutomationModuleConfigurations, [l_inputAutomationModuleConfigurationList], false))]).

jmethod('JcInputAutomationModuleConfigurations', i, jinit_JcInputAutomationModuleConfigurations, [l_inputAutomationModuleConfigurationList],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setHashMap, [new('JcHashMap', [])])),
        local(l_size, send(l_inputAutomationModuleConfigurationList, jm_size, [])),
        local(l_inputAutomationModuleConfiguration, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_inputAutomationModuleConfiguration, send(l_inputAutomationModuleConfigurationList, jm_get, [l_index])),
            do(send(this, jm_add, [l_inputAutomationModuleConfiguration]))])]).

    
jmethod('JcInputAutomationModuleConfigurations', s, jnew, [],
    [ret(alloc('JcInputAutomationModuleConfigurations', jinit_JcInputAutomationModuleConfigurations, [], false))]).

jmethod('JcInputAutomationModuleConfigurations', i, jinit_JcInputAutomationModuleConfigurations, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setHashMap, [new('JcHashMap', [])]))]).

    
jmethod('JcInputAutomationModuleConfigurations', i, jm_add, [l_inputAutomationModuleConfiguration],
    [nop,
        do(send(send(this, jm_getHashMap, []), jm_put, [send(l_inputAutomationModuleConfiguration, jm_getClassName, []), l_inputAutomationModuleConfiguration]))]).

    
jmethod('JcInputAutomationModuleConfigurations', i, jm_remove, [l_inputAutomationModuleConfiguration],
    [nop,
        do(send(send(this, jm_getHashMap, []), jm_remove, [send(l_inputAutomationModuleConfiguration, jm_getClassName, [])]))]).

    
jmethod('JcInputAutomationModuleConfigurations', i, jm_getHashMap, [],
    [nop,
        ret(fld(this, f_hashMap))]).

    
jmethod('JcInputAutomationModuleConfigurations', i, jm_setHashMap, [l_hashMap],
    [nop,
        set(fld(this, f_hashMap), l_hashMap)]).

