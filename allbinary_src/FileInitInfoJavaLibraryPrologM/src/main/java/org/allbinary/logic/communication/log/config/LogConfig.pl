% Generated Code Do Not Modify

jclass('JcLogConfig', 'JObject', [], [f_isEnabled = false, f_name = null, f_description = null, f_path = null, f_fileName = null], [], 'org.allbinary.logic.communication.log.config', class).

jmethod('JcLogConfig', s, jclinit, [],
    [nop]).

    
jmethod('JcLogConfig', s, jnew, [l_aName, l_aDescription, l_aPath, l_aFileName],
    [ret(alloc('JcLogConfig', jinit_JcLogConfig, [l_aName, l_aDescription, l_aPath, l_aFileName], false))]).

jmethod('JcLogConfig', i, jinit_JcLogConfig, [l_aName, l_aDescription, l_aPath, l_aFileName],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_isEnabled), false),
        set(fld(this, f_name), l_aName),
        set(fld(this, f_description), l_aDescription),
        set(fld(this, f_path), l_aPath),
        set(fld(this, f_fileName), l_aFileName)]).

    
jmethod('JcLogConfig', s, jnew, [l_node],
    [ret(alloc('JcLogConfig', jinit_JcLogConfig, [l_node], false))]).

jmethod('JcLogConfig', i, jinit_JcLogConfig, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_enabledValueNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcEntryData', jm_getInstance, []), f_ENABLE), send(l_node, jm_getChildNodes, [])])),
        local(l_isEnabledString, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_enabledValueNode])),
        set(fld(this, f_isEnabled), send(scall('JcBooleanUtil', jm_getInstance, []), jm_getFromString, [l_isEnabledString])),
        local(l_logConfigData, scall('JcLogConfigData', jm_getInstance, [])),
        local(l_nameValueNode, scall('JcDomSearchHelper', jm_getNode, [fld(l_logConfigData, f_NAME), send(l_node, jm_getChildNodes, [])])),
        set(fld(this, f_name), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_nameValueNode])),
        local(l_descriptionValueNode, scall('JcDomSearchHelper', jm_getNode, [fld(l_logConfigData, f_DESCRIPTION), send(l_node, jm_getChildNodes, [])])),
        set(fld(this, f_description), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_descriptionValueNode])),
        local(l_fileValueNode, scall('JcDomSearchHelper', jm_getNode, [fld(l_logConfigData, f_FILE), send(l_node, jm_getChildNodes, [])])),
        set(fld(this, f_fileName), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_fileValueNode]))]).

    
jmethod('JcLogConfig', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcLogConfig', i, jm_isEnabled, [],
    [nop,
        ret(fld(this, f_isEnabled))]).

    
jmethod('JcLogConfig', i, jm_enable, [],
    [nop,
        set(fld(this, f_isEnabled), true)]).

    
jmethod('JcLogConfig', i, jm_disable, [],
    [nop,
        set(fld(this, f_isEnabled), false)]).

    
jmethod('JcLogConfig', i, jm_getDescription, [],
    [nop,
        ret(fld(this, f_description))]).

    
jmethod('JcLogConfig', i, jm_getFileName, [],
    [nop,
        ret(fld(this, f_fileName))]).

    
jmethod('JcLogConfig', i, jm_setName, [l_value],
    [nop,
        set(fld(this, f_name), l_value)]).

    
jmethod('JcLogConfig', i, jm_setDescription, [l_value],
    [nop,
        set(fld(this, f_description), l_value)]).

    
jmethod('JcLogConfig', i, jm_setPath, [l_value],
    [nop,
        set(fld(this, f_path), l_value)]).

    
jmethod('JcLogConfig', i, jm_setFileName, [l_value],
    [nop,
        set(fld(this, f_fileName), l_value)]).

    
jmethod('JcLogConfig', i, jm_getDoc, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_INIT_PATH)])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getFileName, [])])),
        local(l_file, scall('JcAbFile', jm_createAbFile, [send(l_stringBuffer, jm_toString, [])])),
        local(l_document, scall('JcDomDocumentHelper', jm_create, [new('JcAbFileLocalInputStream', [l_file])])),
        ret(l_document)]).

    
jmethod('JcLogConfig', i, jm_getTypeVector, [],
    [nop,
        local(l_logKeyVector, new('JcBasicArrayListD', [])),
        local(l_document, send(this, jm_getDoc, [])),
        local(l_logConfigTypesNodeList, send(l_document, jm_getElementsByTagName, [fld(scall('JcLogConfigTypesData', jm_getInstance, []), f_NAME)])),
        local(l_logConfigTypesNode, send(l_logConfigTypesNodeList, jm_item, [0])),
        local(l_logConfigTypeNodeVector, scall('JcDomSearchHelper', jm_getAllNodes, [fld(scall('JcLogConfigTypeData', jm_getInstance, []), f_NAME), send(l_logConfigTypesNode, jm_getChildNodes, [])])),
        local(l_size, send(l_logConfigTypeNodeVector, jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_node, send(l_logConfigTypeNodeVector, jm_get, [l_i])),
            local(l_logType, scall('JcLogConfigTypes', jm_getInstance, [l_node])),
            do(send(l_logKeyVector, jm_add, [l_logType]))]),
        ret(l_logKeyVector)]).

