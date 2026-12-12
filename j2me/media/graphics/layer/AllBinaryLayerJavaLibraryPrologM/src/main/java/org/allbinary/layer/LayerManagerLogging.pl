% Generated Code Do Not Modify

jclass('JcLayerManagerLogging', 'JcLayerManagerLoggingBase', [], [f_logUtil = null, f_stringBuilder = null, f_APPEND = null, f_APPEND_ = null, f__AT_ = null, f_ATTEMPT_REMOVE_ = null, f_REMOVE_ = null, f_REMOVE = null, f_DID_NOT_REMOVE = null, f_CLEAR = null], ['instance' = null, 'removeFailed' = false], 'org.allbinary.layer', class).

jmethod('JcLayerManagerLogging', s, jclinit, [],
    [nop,
        do(scall('JcLayerManagerLoggingBase', jclinit, [])),
        set(sf('JcLayerManagerLogging', 'instance'), new('JcLayerManagerLogging', [])),
        set(sf('JcLayerManagerLogging', 'removeFailed'), false)]).

jmethod('JcLayerManagerLogging', s, jnew, [],
    [ret(alloc('JcLayerManagerLogging', jinit_JcLayerManagerLogging, [], false))]).

jmethod('JcLayerManagerLogging', i, jinit_JcLayerManagerLogging, [],
    [do(nv(this, 'JcLayerManagerLoggingBase', jinit_JcLayerManagerLoggingBase, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_stringBuilder), new('JcStringMaker', [])),
        set(fld(this, f_APPEND), "append"),
        set(fld(this, f_APPEND_), " append: "),
        set(fld(this, f__AT_), " at: "),
        set(fld(this, f_ATTEMPT_REMOVE_), " Remove Attempt: "),
        set(fld(this, f_REMOVE_), " Remove: "),
        set(fld(this, f_REMOVE), "remove"),
        set(fld(this, f_DID_NOT_REMOVE), " Did not remove: "),
        set(fld(this, f_CLEAR), " Clear List")]).

    
jmethod('JcLayerManagerLogging', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLayerManagerLogging', 'instance'))]).

    
jmethod('JcLayerManagerLogging', i, jm_append, [l_layerInterface],
    [nop,
        if(any([and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerManagerLoggingBase', jm_append, [l_layerInterface]))], []),
        do(send(fld(this, f_stringBuilder), jm_delete, [0, send(fld(this, f_stringBuilder), jm_length, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(fld(this, f_stringBuilder), jm_appendint, [send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [this])]), jm_append, [fld(this, f_APPEND_)]), jm_append, [send(l_layerInterface, jm_getName, [])]), jm_toString, []), this, fld(this, f_APPEND)]))]).

    
jmethod('JcLayerManagerLogging', i, jm_appendAt, [l_layerInterface, l_index],
    [nop,
        if(any([and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerManagerLoggingBase', jm_appendAt, [l_layerInterface, l_index]))], []),
        do(send(fld(this, f_stringBuilder), jm_delete, [0, send(fld(this, f_stringBuilder), jm_length, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(send(fld(this, f_stringBuilder), jm_appendint, [send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [this])]), jm_append, [fld(this, f_APPEND_)]), jm_append, [send(l_layerInterface, jm_getName, [])]), jm_append, [fld(this, f__AT_)]), jm_appendint, [l_index]), jm_toString, []), this, fld(this, f_APPEND)]))]).

    
jmethod('JcLayerManagerLogging', i, jm_remove, [l_layerInterface],
    [nop,
        if(any([and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerManagerLoggingBase', jm_remove, [l_layerInterface]))], []),
        if(eq(l_layerInterface, null), [
            do(send(fld(this, f_stringBuilder), jm_delete, [0, send(fld(this, f_stringBuilder), jm_length, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(fld(this, f_stringBuilder), jm_appendint, [send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [this])]), jm_append, [fld(this, f_ATTEMPT_REMOVE_)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_layerInterface])]), jm_toString, []), this, fld(this, f_REMOVE)]))], [
            do(send(fld(this, f_stringBuilder), jm_delete, [0, send(fld(this, f_stringBuilder), jm_length, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(fld(this, f_stringBuilder), jm_appendint, [send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [this])]), jm_append, [fld(this, f_ATTEMPT_REMOVE_)]), jm_append, [send(l_layerInterface, jm_getName, [])]), jm_toString, []), this, fld(this, f_REMOVE)]))])]).

    
jmethod('JcLayerManagerLogging', i, jm_removeResult, [l_layerManager, l_layerInterface, l_result],
    [nop,
        if(any([and(ne(l_layerManager, null), not(inst(l_layerManager, 'JcLayerManager'))), and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerManagerLoggingBase', jm_removeResult, [l_layerManager, l_layerInterface, l_result]))], []),
        if(eq(l_layerInterface, null), [
            do(send(fld(this, f_stringBuilder), jm_delete, [0, send(fld(this, f_stringBuilder), jm_length, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(fld(this, f_stringBuilder), jm_appendint, [send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [this])]), jm_append, [fld(this, f_REMOVE_)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_layerInterface])]), jm_toString, []), this, fld(this, f_REMOVE)]))], [
            if(l_result, [
            if(sf('JcLayerManagerLogging', 'removeFailed'), [
                do(send(fld(this, f_stringBuilder), jm_delete, [0, send(fld(this, f_stringBuilder), jm_length, [])])),
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(fld(this, f_stringBuilder), jm_appendint, [send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [this])]), jm_append, [fld(this, f_REMOVE_)]), jm_append, [send(l_layerInterface, jm_getName, [])]), jm_toString, []), this, fld(this, f_REMOVE)]))], [])], [
            do(send(fld(this, f_stringBuilder), jm_delete, [0, send(fld(this, f_stringBuilder), jm_length, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(fld(this, f_stringBuilder), jm_appendint, [send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [this])]), jm_append, [fld(this, f_DID_NOT_REMOVE)]), jm_append, [send(l_layerInterface, jm_getName, [])]), jm_toString, []), this, fld(this, f_REMOVE)])),
            set(sf('JcLayerManagerLogging', 'removeFailed'), true)])])]).

    
jmethod('JcLayerManagerLogging', i, jm_log, [l_layerManager],
    [nop,
        do(send(fld(this, f_stringBuilder), jm_delete, [0, send(fld(this, f_stringBuilder), jm_length, [])])),
        local(l_size, send(l_layerManager, jm_getSize, [])),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        do(send(send(fld(this, f_stringBuilder), jm_append, [scall('JcInteger', jm_toHexString, [send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [l_layerManager])])]), jm_append, [fld(l_commonSeps, f_COLON_SEP)])),
        do(send(send(fld(this, f_stringBuilder), jm_appendint, [l_size]), jm_append, [fld(l_commonSeps, f_COLON_SEP)])),
        local(l_allBinaryLayer, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_allBinaryLayer, send(l_layerManager, jm_getLayerAt, [l_index])),
            do(send(send(fld(this, f_stringBuilder), jm_append, [send(l_allBinaryLayer, jm_getName, [])]), jm_append, [fld(l_commonSeps, f_COMMA)]))]),
        do(send(fld(this, f_logUtil), jm_putF, [send(fld(this, f_stringBuilder), jm_toString, []), this, fld(this, f_REMOVE)]))]).

    
jmethod('JcLayerManagerLogging', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_stringBuilder), jm_delete, [0, send(fld(this, f_stringBuilder), jm_length, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(fld(this, f_stringBuilder), jm_appendint, [send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [this])]), jm_append, [fld(this, f_CLEAR)]), jm_toString, []), this, fld(this, f_CLEAR)]))]).

