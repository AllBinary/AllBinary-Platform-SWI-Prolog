% Generated Code Do Not Modify

jclass('JcGroupLayerManagerListener', 'JcLayerManagerEventListener', [], [f_logUtil = null, f_list = null], ['SINGLETON' = null], 'org.allbinary.game.layer.identification', class).

jmethod('JcGroupLayerManagerListener', s, jclinit, [],
    [nop,
        do(scall('JcLayerManagerEventListener', jclinit, [])),
        set(sf('JcGroupLayerManagerListener', 'SINGLETON'), new('JcGroupLayerManagerListener', []))]).

    
jmethod('JcGroupLayerManagerListener', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGroupLayerManagerListener', 'SINGLETON'))]).

    
jmethod('JcGroupLayerManagerListener', s, jnew, [],
    [ret(alloc('JcGroupLayerManagerListener', jinit_JcGroupLayerManagerListener, [], false))]).

jmethod('JcGroupLayerManagerListener', i, jinit_JcGroupLayerManagerListener, [],
    [nop,
        do(nv(this, 'JcLayerManagerEventListener', jinit_JcLayerManagerEventListener, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        do(send(scall('JcLayerManagerEventHandler', jm_getInstance, []), jm_addListener, [this]))]).

    
jmethod('JcGroupLayerManagerListener', i, jm_clear, [],
    [nop,
        local(l_groupList, null),
        local(l_size, send(fld(this, f_list), jm_size, [])),
        for([local(l_index, bin(i, sub, l_size, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_groupList, idx(fld(fld(this, f_list), f_objectArray), l_index)),
            do(send(l_groupList, jm_clear, []))])]).

    
jmethod('JcGroupLayerManagerListener', i, jm_getGroupSizeFromInterface, [l_groupInterfaceCompositeInterface],
    [nop,
        local(l_groupInterfaceArray, send(l_groupInterfaceCompositeInterface, jm_getGroupInterface, [])),
        ret(send(this, jm_getGroupSize, [idx(l_groupInterfaceArray, 0)]))]).

    
jmethod('JcGroupLayerManagerListener', i, jm_getGroupSize, [l_groupInterface],
    [nop,
        local(l_id, conv(i, send(l_groupInterface, jm_getGroupId, []))),
        ret(send(this, jm_getGroupSizeById, [l_id]))]).

    
jmethod('JcGroupLayerManagerListener', i, jm_getList, [l_groupInterface],
    [nop,
        local(l_id, conv(i, send(l_groupInterface, jm_getGroupId, []))),
        ret(send(this, jm_getListById, [l_id]))]).

    
jmethod('JcGroupLayerManagerListener', i, jm_getListById, [l_groupId],
    [nop,
        local(l_groupList, idx(fld(fld(this, f_list), f_objectArray), l_groupId)),
        ret(l_groupList)]).

    
jmethod('JcGroupLayerManagerListener', i, jm_getGroupSizeById, [l_groupId],
    [nop,
        local(l_groupList, idx(fld(fld(this, f_list), f_objectArray), l_groupId)),
        local(l_size, send(l_groupList, jm_size, [])),
        ret(l_size)]).

    
jmethod('JcGroupLayerManagerListener', i, jm_areAllOtherGroupsEmpty, [l_groupInterface],
    [nop,
        local(l_id, conv(i, send(l_groupInterface, jm_getGroupId, []))),
        local(l_size, send(fld(this, f_list), jm_size, [])),
        for([local(l_index, bin(i, sub, l_size, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            if(ne(l_id, l_index), [
                local(l_groupSize, send(this, jm_getGroupSizeById, [l_index])),
                if(ne(l_groupSize, 0), [
                    do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Group Size: "]), jm_appendint, [l_groupSize]), jm_toString, []), this, "areAllOtherGroupsEmpty"])),
                    ret(false)], [])], [])]),
        ret(true)]).

    
jmethod('JcGroupLayerManagerListener', i, jm_isIdInList, [l_id, l_excludeGroupList],
    [nop,
        local(l_size, send(l_excludeGroupList, jm_size, [])),
        local(l_groupInterfaceArray, null),
        local(l_groupInterface, null),
        local(l_groupId, 0),
        for([local(l_index, bin(i, sub, l_size, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_groupInterfaceArray, idx(fld(l_excludeGroupList, f_objectArray), l_index)),
            local(l_size2, alen(l_groupInterfaceArray)),
            for([local(l_index2, 0)], cmp(lt, l_index2, l_size2), [do(pre(l_index2, i, 1))], [
                set(l_groupInterface, idx(l_groupInterfaceArray, l_index2)),
                set(l_groupId, conv(i, send(l_groupInterface, jm_getGroupId, []))),
                if(eq(l_groupId, l_id), [
                    ret(true)], [])])]),
        ret(false)]).

    
jmethod('JcGroupLayerManagerListener', i, jm_areAllOtherGroupsLessThan, [l_excludeGroupList, l_maxSize],
    [nop,
        local(l_size, send(fld(this, f_list), jm_size, [])),
        for([local(l_index, bin(i, sub, l_size, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            if(not(send(this, jm_isIdInList, [l_index, l_excludeGroupList])), [
                local(l_groupSize, send(this, jm_getGroupSizeById, [l_index])),
                if(cmp(ge, l_groupSize, l_maxSize), [
                    ret(false)], [])], [])]),
        ret(true)]).

    
jmethod('JcGroupLayerManagerListener', i, jm_init, [l_total],
    [nop,
        while(cmp(le, send(fld(this, f_list), jm_size, []), bin(i, add, l_total, 1)), [
            do(send(fld(this, f_list), jm_add, [new('JcBasicArrayListD', [])]))])]).

    
jmethod('JcGroupLayerManagerListener', i, jm_onEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcLayerManagerEventListener', jm_onEvent, [l_eventObject]))], []),
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcGroupLayerManagerListener', i, jm_onCreateLayerManagerEvent, [l_layerManagerEvent],
    [nop,
        if(any([and(ne(l_layerManagerEvent, null), not(inst(l_layerManagerEvent, 'JcLayerManagerEvent')))]), [ret(sup(this, 'JcLayerManagerEventListener', jm_onCreateLayerManagerEvent, [l_layerManagerEvent]))], []),
        local(l_layerInterface, send(l_layerManagerEvent, jm_getLayerInterface, [])),
        local(l_groupInterfaceArray, send(l_layerInterface, jm_getGroupInterface, [])),
        local(l_size, alen(l_groupInterfaceArray)),
        local(l_id, 0),
        local(l_groupList, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_id, conv(i, send(idx(l_groupInterfaceArray, l_index), jm_getGroupId, []))),
            set(l_groupList, idx(fld(fld(this, f_list), f_objectArray), l_id)),
            if(eq(l_groupList, null), [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["id: "]), jm_appendint, [l_id]), jm_toString, []), this, "onCreateLayerManagerEvent"]))], []),
            if(not(send(l_groupList, jm_contains, [l_layerInterface])), [
                do(send(l_groupList, jm_add, [l_layerInterface]))], [])])]).

    
jmethod('JcGroupLayerManagerListener', i, jm_onDeleteLayerManagerEvent, [l_layerManagerEvent],
    [nop,
        if(any([and(ne(l_layerManagerEvent, null), not(inst(l_layerManagerEvent, 'JcLayerManagerEvent')))]), [ret(sup(this, 'JcLayerManagerEventListener', jm_onDeleteLayerManagerEvent, [l_layerManagerEvent]))], []),
        local(l_layerInterface, send(l_layerManagerEvent, jm_getLayerInterface, [])),
        local(l_groupInterfaceArray, send(l_layerInterface, jm_getGroupInterface, [])),
        local(l_size, alen(l_groupInterfaceArray)),
        local(l_id, 0),
        local(l_groupList, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_id, conv(i, send(idx(l_groupInterfaceArray, l_index), jm_getGroupId, []))),
            set(l_groupList, idx(fld(fld(this, f_list), f_objectArray), l_id)),
            do(send(l_groupList, jm_remove, [l_layerInterface]))])]).

    
jmethod('JcGroupLayerManagerListener', i, jm_log, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_GROUP, "Group: "),
        local(l_SPACE, fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)),
        local(l_TOTAL_LABEL, fld(scall('JcCommonLabels', jm_getInstance, []), f_TOTAL_LABEL)),
        local(l_size, send(fld(this, f_list), jm_size, [])),
        for([local(l_index, bin(i, sub, l_size, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_groupList, idx(fld(fld(this, f_list), f_objectArray), l_index)),
            do(send(l_stringBuffer, jm_append, [l_GROUP])),
            do(send(l_stringBuffer, jm_appendint, [l_index])),
            do(send(l_stringBuffer, jm_append, [l_SPACE])),
            do(send(l_stringBuffer, jm_append, [l_TOTAL_LABEL])),
            do(send(l_stringBuffer, jm_appendint, [send(l_groupList, jm_size, [])])),
            do(send(l_stringBuffer, jm_append, [l_SPACE]))]),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "log"]))]).

