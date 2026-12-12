% Generated Code Do Not Modify

jclass('JcLoggingInitInfo', 'JObject', [], [], ['logConfigInfoList' = null, 'hasRead' = false], 'org.allbinary.logic.communication.log.config', class).

jmethod('JcLoggingInitInfo', s, jclinit, [],
    [nop,
        set(sf('JcLoggingInitInfo', 'logConfigInfoList'), null),
        set(sf('JcLoggingInitInfo', 'hasRead'), false)]).

    
jmethod('JcLoggingInitInfo', s, jnew, [],
    [ret(alloc('JcLoggingInitInfo', jinit_JcLoggingInitInfo, [], false))]).

jmethod('JcLoggingInitInfo', i, jinit_JcLoggingInitInfo, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLoggingInitInfo', s, jm_write, [],
    [nop,
        try([
            set(sf('JcLoggingInitInfo', 'hasRead'), false)], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcLoggingInitInfo', s, jm_read, [],
    [nop,
        try([], [c(['JcException'], l_e, [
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

    
jmethod('JcLoggingInitInfo', s, jm_set, [l_logConfigInfoList],
    [nop,
        set(sf('JcLoggingInitInfo', 'logConfigInfoList'), l_logConfigInfoList)]).

    
jmethod('JcLoggingInitInfo', s, jm_get, [],
    [nop,
        do(scall('JcLoggingInitInfo', jm_updateIfNeeded, [])),
        ret(sf('JcLoggingInitInfo', 'logConfigInfoList'))]).

    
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
            ret(null)], [c(['JcException'], l_e, [
            ret("Error")])], none)]).

