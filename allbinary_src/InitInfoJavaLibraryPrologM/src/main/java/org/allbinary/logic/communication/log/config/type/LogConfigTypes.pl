% Generated Code Do Not Modify

jclass('JcLogConfigTypes', 'JObject', [], [], ['JSP_ERROR_NO_FUNCTION' = null, 'LOGGING' = null], 'org.allbinary.logic.communication.log.config.type', class).

jmethod('JcLogConfigTypes', s, jclinit, [],
    [nop,
        set(sf('JcLogConfigTypes', 'JSP_ERROR_NO_FUNCTION'), "in JSP Not In Function"),
        set(sf('JcLogConfigTypes', 'LOGGING'), new('JcBasicArrayListD', [])),
        do(scall('JcLogConfigTypes', jclinitBlock1, []))]).

    
jmethod('JcLogConfigTypes', s, jclinitBlock1, [],
    [nop,
        do(scall('JcLogConfigTypes', jm_init, []))]).

    
jmethod('JcLogConfigTypes', s, jnew, [],
    [ret(alloc('JcLogConfigTypes', jinit_JcLogConfigTypes, [], false))]).

jmethod('JcLogConfigTypes', i, jinit_JcLogConfigTypes, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLogConfigTypes', s, jm_init, [],
    [nop,
        try([
            do(scall('JcPreLogUtil', jm_put, ["Initialize LogconfigTypes", "LogConfigTypes", "init()"])),
            do(scall('JcLogConfigTypeFactory', jm_getInstance, [])),
            local(l_loggingInitInfo, new('JcLoggingInitInfo', [])),
            local(l_logConfigTypeVector, send(l_loggingInitInfo, jm_getTypeList, [])),
            do(scall('JcPreLogUtil', jm_put, [cat(str("Number Of Log Configs: "), str(send(l_loggingInitInfo, jm_getNumberOfLogConfigs, []))), "LogConfigTypes", "init()"])),
            do(scall('JcPreLogUtil', jm_put, [cat(str("Number Of Log Config Type Names: "), str(send(l_logConfigTypeVector, jm_size, []))), "LogConfigTypes", "init()"])),
            do(send(sf('JcLogConfigTypes', 'LOGGING'), jm_addAllList, [l_logConfigTypeVector])),
            do(send(sf('JcLogConfigTypes', 'LOGGING'), jm_add, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_NETBEANS_MODULE)]))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putSE, ["Unable to initialize LogConfigTypes", "LogConfigTypes", "init()", l_e]))])], none)]).

    
jmethod('JcLogConfigTypes', s, jm_getInstance, [l_node],
    [nop,
        local(l_nameValueNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcLogConfigTypeData', jm_getInstance, []), f_NAME), send(l_node, jm_getChildNodes, [])])),
        local(l_name, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_nameValueNode])),
        local(l_descriptionValueNode, scall('JcDomSearchHelper', jm_getNodeNoThrow, [fld(scall('JcLogConfigTypeData', jm_getInstance, []), f_DESCRIPTION), send(l_node, jm_getChildNodes, [])])),
        if(ne(l_descriptionValueNode, null), [
            local(l_description, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_descriptionValueNode]))], []),
        local(l_availableLogConfigTypes, sf('JcLogConfigType', 'availableLogConfigTypes')),
        local(l_size, send(l_availableLogConfigTypes, jm_size, [])),
        local(l_logConfigType, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_logConfigType, send(l_availableLogConfigTypes, jm_get, [l_index])),
            if(eq(send(send(l_logConfigType, jm_getName, []), jm_compareTo, [l_name]), 0), [
                ret(l_logConfigType)], [])]),
        throw(new('JcException', [cat(str("No Such LogConfigType: "), str(l_name))]))]).

