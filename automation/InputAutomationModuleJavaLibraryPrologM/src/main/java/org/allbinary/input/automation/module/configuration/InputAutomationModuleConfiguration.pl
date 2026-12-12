% Generated Code Do Not Modify

jclass('JcInputAutomationModuleConfiguration', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_className = null, f_name = null, f_inputAutomationModuleInterface = null], [], 'org.allbinary.input.automation.module.configuration', class).

jmethod('JcInputAutomationModuleConfiguration', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationModuleConfiguration', s, jnew, [],
    [ret(alloc('JcInputAutomationModuleConfiguration', jinit_JcInputAutomationModuleConfiguration, [], false))]).

jmethod('JcInputAutomationModuleConfiguration', i, jinit_JcInputAutomationModuleConfiguration, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcInputAutomationModuleConfiguration', s, jnew, [l_abeClientInformation, l_node],
    [ret(alloc('JcInputAutomationModuleConfiguration', jinit_JcInputAutomationModuleConfiguration, [l_abeClientInformation, l_node], false))]).

jmethod('JcInputAutomationModuleConfiguration', i, jinit_JcInputAutomationModuleConfiguration, [l_abeClientInformation, l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(this, jm_init, [l_abeClientInformation, l_node]))]).

    
jmethod('JcInputAutomationModuleConfiguration', s, jnew, [l_abeClientInformation, l_name, l_className],
    [ret(alloc('JcInputAutomationModuleConfiguration', jinit_JcInputAutomationModuleConfiguration, [l_abeClientInformation, l_name, l_className], false))]).

jmethod('JcInputAutomationModuleConfiguration', i, jinit_JcInputAutomationModuleConfiguration, [l_abeClientInformation, l_name, l_className],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(this, jm_setName, [l_name])),
        do(send(this, jm_setClassName, [l_className])),
        do(send(this, jm_init, [l_abeClientInformation]))]).

    
jmethod('JcInputAutomationModuleConfiguration', s, jnew, [l_inputAutomationModuleInterface],
    [ret(alloc('JcInputAutomationModuleConfiguration', jinit_JcInputAutomationModuleConfiguration, [l_inputAutomationModuleInterface], false))]).

jmethod('JcInputAutomationModuleConfiguration', i, jinit_JcInputAutomationModuleConfiguration, [l_inputAutomationModuleInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(this, jm_setInputAutomationModuleInterface, [l_inputAutomationModuleInterface])),
        do(send(this, jm_setClassName, [send(send(fld(this, f_inputAutomationModuleInterface), jm_getClass, []), jm_getName, [])]))]).

    
jmethod('JcInputAutomationModuleConfiguration', i, jm_init, [l_abeClientInformation, l_node],
    [nop,
        local(l_nodeList, send(l_node, jm_getChildNodes, [])),
        if(ne(l_nodeList, null), [
            local(l_classNameNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcDynamicObjectData', 'NAME'), l_nodeList])),
            if(ne(l_classNameNode, null), [
                do(send(this, jm_setClassName, [scall('JcDomNodeHelper', jm_getTextNodeValue, [l_classNameNode])])),
                do(send(this, jm_init, [l_abeClientInformation]))], [
                do(send(fld(this, f_logUtil), jm_putF, ["Class Node Null", this, fld(fld(this, f_commonStrings), f_INIT)]))])], [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(sf('JcInputAutomationData', 'NAME')), str(" Node Has No Children")), this, "Contructor"]))])]).

    
jmethod('JcInputAutomationModuleConfiguration', i, jm_init, [l_abeClientInformation],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Name: "), str(send(this, jm_getName, []))), this, fld(fld(this, f_commonStrings), f_INIT)])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("ClassName: "), str(fld(this, f_className))), this, fld(fld(this, f_commonStrings), f_INIT)])),
            do(send(this, jm_setInputAutomationModuleInterface, [send(send(scall('JcAbeFactory', jm_getInstance, []), jm_getInstance, []), jm_getInstance, [l_abeClientInformation, send(this, jm_getClassName, [])])]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_INIT), l_e])),
            throw(new('JcRuntimeException', []))])], none)]).

    
jmethod('JcInputAutomationModuleConfiguration', i, jm_toDomNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [sf('JcInputAutomationModuleData', 'NAME')])),
        local(l_classNameNode, scall('JcModDomHelper', jm_createTextNode, [l_document, sf('JcDynamicObjectData', 'NAME'), send(this, jm_getClassName, [])])),
        do(send(l_node, jm_appendChild, [l_classNameNode])),
        ret(l_node)]).

    
jmethod('JcInputAutomationModuleConfiguration', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcInputAutomationModuleConfiguration', i, jm_setName, [l_name],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Name: "), str(l_name)), this, "setName"])),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcInputAutomationModuleConfiguration', i, jm_getClassName, [],
    [nop,
        ret(fld(this, f_className))]).

    
jmethod('JcInputAutomationModuleConfiguration', i, jm_setClassName, [l_className],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("ClassName : "), str(l_className)), this, "setClassName"])),
        set(fld(this, f_className), l_className)]).

    
jmethod('JcInputAutomationModuleConfiguration', i, jm_getInputAutomationModuleInterface, [],
    [nop,
        ret(fld(this, f_inputAutomationModuleInterface))]).

    
jmethod('JcInputAutomationModuleConfiguration', i, jm_setInputAutomationModuleInterface, [l_inputAutomationModuleInterface],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("InputAutomationModuleFactoryInterface : "), str(l_inputAutomationModuleInterface)), this, "setInputAutomationModuleInterface"])),
        set(fld(this, f_inputAutomationModuleInterface), l_inputAutomationModuleInterface),
        do(send(this, jm_setName, [send(fld(this, f_inputAutomationModuleInterface), jm_getName, [])]))]).

