% Generated Code Do Not Modify

jclass('JcLayerManager', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_systemWrapper = null, f_tsUtil = null, f_layerManagerLogging = null, f_list = null, f_anyType = null], [], 'org.allbinary.layer', class).

jmethod('JcLayerManager', s, jclinit, [],
    [nop]).

    
jmethod('JcLayerManager', s, jnew, [l_layerManagerLogging],
    [ret(alloc('JcLayerManager', jinit_JcLayerManager, [l_layerManagerLogging], false))]).

jmethod('JcLayerManager', i, jinit_JcLayerManager, [l_layerManagerLogging],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_systemWrapper), scall('JcABSystemWrapper', jm_getInstance, [])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_anyType), new('JcSynchObject', [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        set(fld(this, f_layerManagerLogging), l_layerManagerLogging)]).

    
jmethod('JcLayerManager', i, jm_contains, [l_layerInterface],
    [nop,
        ret(send(fld(this, f_list), jm_contains, [l_layerInterface]))]).

    
jmethod('JcLayerManager', i, jm_update, [l_layerInterface],
    [nop,
        local(l_had, send(fld(this, f_list), jm_remove, [l_layerInterface])),
        if(l_had, [
            local(l_nextLayerInterface, null),
            local(l_size, send(fld(this, f_list), jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_nextLayerInterface, send(fld(this, f_list), jm_get, [l_index])),
                if(cmp(gt, send(l_layerInterface, jm_getZP, []), send(l_nextLayerInterface, jm_getZP, [])), [
                    do(send(fld(this, f_list), jm_addAt, [l_index, l_layerInterface])),
                    ret], [])]),
            do(send(fld(this, f_list), jm_add, [l_layerInterface]))], [])]).

    
jmethod('JcLayerManager', i, jm_insert, [l_layerInterface],
    [nop,
        local(l_nextLayerInterface, null),
        local(l_size, send(fld(this, f_list), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_nextLayerInterface, send(fld(this, f_list), jm_get, [l_index])),
            if(cmp(gt, send(l_layerInterface, jm_getZP, []), send(l_nextLayerInterface, jm_getZP, [])), [
                do(send(this, jm_appendAt, [l_layerInterface, l_index])),
                ret], [])]),
        do(send(this, jm_append, [l_layerInterface]))]).

    
jmethod('JcLayerManager', i, jm_append, [l_layerInterface],
    [nop,
        do(send(fld(this, f_layerManagerLogging), jm_append, [l_layerInterface])),
        do(send(fld(this, f_list), jm_add, [l_layerInterface]))]).

    
jmethod('JcLayerManager', i, jm_appendAt, [l_layerInterface, l_index],
    [nop,
        do(send(fld(this, f_layerManagerLogging), jm_appendAt, [l_layerInterface, l_index])),
        do(send(fld(this, f_list), jm_addAt, [l_index, l_layerInterface]))]).

    
jmethod('JcLayerManager', i, jm_remove, [l_layerInterface],
    [nop,
        block([do(fld(this, f_anyType)), 
            do(send(fld(this, f_layerManagerLogging), jm_remove, [l_layerInterface])),
            local(l_result, send(fld(this, f_list), jm_remove, [l_layerInterface])),
            do(send(fld(this, f_layerManagerLogging), jm_removeResult, [this, l_layerInterface, l_result]))])]).

    
jmethod('JcLayerManager', i, jm_getLayerAt, [l_index],
    [nop,
        ret(idx(fld(fld(this, f_list), f_objectArray), l_index))]).

    
jmethod('JcLayerManager', i, jm_getSize, [],
    [nop,
        ret(send(fld(this, f_list), jm_size, []))]).

    
jmethod('JcLayerManager', i, jm_cleanup, [],
    [nop,
        block([do(fld(this, f_anyType)), 
            do(send(fld(this, f_list), jm_clear, [])),
            do(send(fld(this, f_layerManagerLogging), jm_clear, [])),
            do(send(fld(this, f_tsUtil), jm_gc, [])),
            do(send(fld(this, f_tsUtil), jm_gc, []))])]).

    
jmethod('JcLayerManager', i, jm_paint, [l_g, l_x, l_y],
    [nop,
        block([do(fld(this, f_anyType)), 
            local(l_comp, null),
            for([local(l_index, send(fld(this, f_list), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
                set(l_comp, idx(fld(fld(this, f_list), f_objectArray), l_index)),
                if(and(ne(l_comp, null), send(l_comp, jm_isVisible, [])), [
                    do(send(l_comp, jm_paint, [l_g]))], [])])])]).

