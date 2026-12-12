% Generated Code Do Not Modify

jclass('JcLoggingInitInfo', 'JObject', [], [], ['INITFILENAME' = null, 'PACKAGE' = null, 'logConfigInfoList' = null, 'hasRead' = false], 'org.allbinary.logic.communication.log.config', class).

jmethod('JcLoggingInitInfo', s, jclinit, [],
    [nop,
        set(sf('JcLoggingInitInfo', 'INITFILENAME'), "logConfig.xml"),
        set(sf('JcLoggingInitInfo', 'PACKAGE'), fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_INIT_PATH)),
        set(sf('JcLoggingInitInfo', 'logConfigInfoList'), null),
        set(sf('JcLoggingInitInfo', 'hasRead'), false)]).

    
jmethod('JcLoggingInitInfo', s, jnew, [],
    [ret(alloc('JcLoggingInitInfo', jinit_JcLoggingInitInfo, [], false))]).

jmethod('JcLoggingInitInfo', i, jinit_JcLoggingInitInfo, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLoggingInitInfo', s, jm_getDoc, [],
    [nop,
        local(l_path, cat(str(scall('JcURLGLOBALS', jm_getWebappPath, [])), str(sf('JcLoggingInitInfo', 'PACKAGE')))),
        local(l_FILEABPATH, new('JcAbPath', [l_path, sf('JcLoggingInitInfo', 'INITFILENAME')])),
        local(l_file, scall('JcAbFile', jm_createAbFileFromAbPath, [l_FILEABPATH])),
        local(l_document, scall('JcDomDocumentHelper', jm_create, [new('JcAbFileLocalInputStream', [l_file])])),
        ret(l_document)]).

    
jmethod('JcLoggingInitInfo', s, jm_write, [],
    [nop,
        try([
            set(sf('JcLoggingInitInfo', 'hasRead'), false)], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcLoggingInitInfo', s, jm_read, [],
    [nop,
        try([
            local(l_document, scall('JcLoggingInitInfo', jm_getDoc, [])),
            local(l_logConfigsNodeList, send(l_document, jm_getElementsByTagName, [fld(scall('JcLogConfigsData', jm_getInstance, []), f_NAME)])),
            local(l_logConfigsNode, send(l_logConfigsNodeList, jm_item, [0])),
            local(l_logConfigNodeVector, scall('JcDomSearchHelper', jm_getAllNodes, [fld(scall('JcLogConfigData', jm_getInstance, []), f_NAME), send(l_logConfigsNode, jm_getChildNodes, [])])),
            set(sf('JcLoggingInitInfo', 'logConfigInfoList'), new('JcBasicArrayListD', [])),
            local(l_size, send(l_logConfigNodeVector, jm_size, [])),
            for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
                local(l_node, send(l_logConfigNodeVector, jm_get, [l_i])),
                local(l_logConfigInfo, new('JcLogConfig', [l_node])),
                do(send(sf('JcLoggingInitInfo', 'logConfigInfoList'), jm_add, [l_logConfigInfo]))])], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcLoggingInitInfo', s, jm_setHasRead, [l_value],
    [nop,
        set(sf('JcLoggingInitInfo', 'hasRead'), l_value)]).

    
jmethod('JcLoggingInitInfo', s, jm_updateIfNeeded, [],
    [nop,
        if(not(sf('JcLoggingInitInfo', 'hasRead')), [
            do(scall('JcLoggingInitInfo', jm_read, [])),
            set(sf('JcLoggingInitInfo', 'hasRead'), true),
            if(eq(sf('JcLoggingInitInfo', 'logConfigInfoList'), null), [
                throw(new('JcException', ["Read Failed"]))], [])], [])]).

    
jmethod('JcLoggingInitInfo', i, jm_isValid, [],
    [nop,
        try([
            ret(true)], [c(['JcException'], l_e, [
            ret(false)])], none)]).

    
jmethod('JcLoggingInitInfo', s, jm_set, [l_logConfigInfoVector],
    [nop,
        set(sf('JcLoggingInitInfo', 'logConfigInfoList'), l_logConfigInfoVector)]).

    
jmethod('JcLoggingInitInfo', s, jm_get, [],
    [nop,
        do(scall('JcLoggingInitInfo', jm_updateIfNeeded, [])),
        ret(sf('JcLoggingInitInfo', 'logConfigInfoList'))]).

    
jmethod('JcLoggingInitInfo', s, jm_getTypeNameList, [],
    [nop,
        do(scall('JcLoggingInitInfo', jm_updateIfNeeded, [])),
        local(l_allLogTypeVector, new('JcBasicArrayListD', [])),
        local(l_size, send(sf('JcLoggingInitInfo', 'logConfigInfoList'), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_logConfigInfo, idx(fld(sf('JcLoggingInitInfo', 'logConfigInfoList'), f_objectArray), l_index)),
            local(l_logTypeVector, send(l_logConfigInfo, jm_getTypeVector, [])),
            if(send(l_logConfigInfo, jm_isEnabled, []), [
                do(send(l_allLogTypeVector, jm_addAllList, [l_logTypeVector]))], [])]),
        ret(l_allLogTypeVector)]).

    
jmethod('JcLoggingInitInfo', s, jm_getTypeList, [],
    [nop,
        do(scall('JcLoggingInitInfo', jm_updateIfNeeded, [])),
        local(l_allLogTypeVector, new('JcBasicArrayListD', [])),
        local(l_size, send(sf('JcLoggingInitInfo', 'logConfigInfoList'), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_logConfigInfo, idx(fld(sf('JcLoggingInitInfo', 'logConfigInfoList'), f_objectArray), l_index)),
            local(l_logTypeVector, send(l_logConfigInfo, jm_getTypeVector, [])),
            if(send(l_logConfigInfo, jm_isEnabled, []), [
                do(send(l_allLogTypeVector, jm_addAllList, [l_logTypeVector]))], [])]),
        ret(l_allLogTypeVector)]).

    
jmethod('JcLoggingInitInfo', i, jm_getNumberOfLogConfigs, [],
    [nop,
        ret(send(sf('JcLoggingInitInfo', 'logConfigInfoList'), jm_size, []))]).

    
jmethod('JcLoggingInitInfo', i, jm_toString, [],
    [nop,
        try([
            local(l_document, scall('JcLoggingInitInfo', jm_getDoc, [])),
            ret(scall('JcXmlDocumentHelper', jm_toString, [l_document]))], [c(['JcException'], l_e, [
            ret("Error")])], none)]).

