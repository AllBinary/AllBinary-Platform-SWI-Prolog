% Generated Code Do Not Modify

jclass('JcAllBinaryLayerManager', 'JcLayerManager', [], [f_layerManagerEventHandler = null, f_createLayerManagerEvent = null, f_deleteLayerManagerEvent = null, f_basicLayerProcessorArray = null], [], 'org.allbinary.layer', class).

jmethod('JcAllBinaryLayerManager', s, jclinit, [],
    [nop,
        do(scall('JcLayerManager', jclinit, []))]).

    
jmethod('JcAllBinaryLayerManager', s, jnew, [],
    [ret(alloc('JcAllBinaryLayerManager', jinit_JcAllBinaryLayerManager, [], false))]).

jmethod('JcAllBinaryLayerManager', i, jinit_JcAllBinaryLayerManager, [],
    [nop,
        do(nv(this, 'JcLayerManager', jinit_JcLayerManager, [scall('JcLayerManagerNoDebug', jm_getInstance, [])])),
        set(fld(this, f_layerManagerEventHandler), scall('JcLayerManagerEventHandler', jm_getInstance, [])),
        set(fld(this, f_createLayerManagerEvent), new('JcLayerManagerEvent', [this, fld(fld(this, f_layerManagerEventHandler), f_CREATE)])),
        set(fld(this, f_deleteLayerManagerEvent), new('JcLayerManagerEvent', [this, fld(fld(this, f_layerManagerEventHandler), f_DELETE)])),
        set(fld(this, f_basicLayerProcessorArray), newarr([0], null))]).

    
jmethod('JcAllBinaryLayerManager', i, jm_getLayerProcessorArray, [],
    [nop,
        ret(fld(this, f_basicLayerProcessorArray))]).

    
jmethod('JcAllBinaryLayerManager', i, jm_setLayerProcessorArray, [l_layerProcessorArray],
    [nop,
        set(fld(this, f_basicLayerProcessorArray), l_layerProcessorArray)]).

    
jmethod('JcAllBinaryLayerManager', i, jm_log, [],
    [nop,
        local(l_size, alen(fld(this, f_basicLayerProcessorArray))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_layerProcessorInterface, idx(fld(this, f_basicLayerProcessorArray), l_index))])]).

    
jmethod('JcAllBinaryLayerManager', i, jm_append, [l_layerInterface],
    [nop,
        if(any([and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerManager', jm_append, [l_layerInterface]))], []),
        if(not(send(this, jm_contains, [l_layerInterface])), [
            do(send(this, jm_appendProcessors, [l_layerInterface])),
            do(sup(this, 'JcLayerManager', jm_append, [l_layerInterface]))], [])]).

    
jmethod('JcAllBinaryLayerManager', i, jm_appendAt, [l_layerInterface, l_index],
    [nop,
        if(any([and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerManager', jm_appendAt, [l_layerInterface, l_index]))], []),
        if(not(send(this, jm_contains, [l_layerInterface])), [
            do(send(this, jm_appendProcessors, [l_layerInterface])),
            do(sup(this, 'JcLayerManager', jm_appendAt, [l_layerInterface, l_index]))], [])]).

    
jmethod('JcAllBinaryLayerManager', i, jm_appendProcessors, [l_layerInterface],
    [nop,
        do(send(fld(this, f_createLayerManagerEvent), jm_setLayerInterface, [l_layerInterface])),
        do(send(fld(this, f_layerManagerEventHandler), jm_fireEvent, [fld(this, f_createLayerManagerEvent)])),
        local(l_layerProcessorInterface, null),
        for([local(l_index, alen(fld(this, f_basicLayerProcessorArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_layerProcessorInterface, idx(fld(this, f_basicLayerProcessorArray), l_index)),
            if(send(l_layerProcessorInterface, jm_isProcessorLayer, [l_layerInterface]), [
                do(send(send(l_layerProcessorInterface, jm_getLayerManager, []), jm_append, [l_layerInterface]))], [])])]).

    
jmethod('JcAllBinaryLayerManager', i, jm_remove, [l_layerInterface],
    [nop,
        if(any([and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcLayerManager', jm_remove, [l_layerInterface]))], []),
        do(send(fld(this, f_deleteLayerManagerEvent), jm_setLayerInterface, [l_layerInterface])),
        do(send(fld(this, f_layerManagerEventHandler), jm_fireDeleteEvent, [fld(this, f_deleteLayerManagerEvent)])),
        local(l_layerProcessorInterface, null),
        for([local(l_index, alen(fld(this, f_basicLayerProcessorArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_layerProcessorInterface, idx(fld(this, f_basicLayerProcessorArray), l_index)),
            do(send(send(l_layerProcessorInterface, jm_getLayerManager, []), jm_remove, [l_layerInterface]))]),
        do(sup(this, 'JcLayerManager', jm_remove, [l_layerInterface]))]).

    
jmethod('JcAllBinaryLayerManager', i, jm_process, [],
    [nop,
        local(l_layerProcessorInterface, null),
        local(l_size, alen(fld(this, f_basicLayerProcessorArray))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_layerProcessorInterface, idx(fld(this, f_basicLayerProcessorArray), l_index)),
            do(send(l_layerProcessorInterface, jm_process, [this]))])]).

    
jmethod('JcAllBinaryLayerManager', i, jm_cleanup, [],
    [nop,
        local(l_layerProcessorInterface, null),
        local(l_size, alen(fld(this, f_basicLayerProcessorArray))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_layerProcessorInterface, idx(fld(this, f_basicLayerProcessorArray), l_index)),
            do(send(send(l_layerProcessorInterface, jm_getLayerManager, []), jm_cleanup, []))]),
        do(sup(this, 'JcLayerManager', jm_cleanup, []))]).

