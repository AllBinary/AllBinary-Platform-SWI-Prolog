% Generated Code Do Not Modify

jclass('JcGeographicMapCellPositionEventHandler', 'JcBasicEventHandler', [], [f_list = null], ['instance' = null], 'org.allbinary.media.graphics.geography.map.event', class).

jmethod('JcGeographicMapCellPositionEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcGeographicMapCellPositionEventHandler', 'instance'), new('JcGeographicMapCellPositionEventHandler', []))]).

    
jmethod('JcGeographicMapCellPositionEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGeographicMapCellPositionEventHandler', 'instance'))]).

    
jmethod('JcGeographicMapCellPositionEventHandler', s, jnew, [],
    [ret(alloc('JcGeographicMapCellPositionEventHandler', jinit_JcGeographicMapCellPositionEventHandler, [], false))]).

jmethod('JcGeographicMapCellPositionEventHandler', i, jinit_JcGeographicMapCellPositionEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcGeographicMapCellPositionEventHandler', i, jm_addListener, [l_miniMapLayer],
    [nop,
        if(not(send(fld(this, f_list), jm_contains, [l_miniMapLayer])), [
            do(send(fld(this, f_list), jm_add, [l_miniMapLayer]))], [])]).

    
jmethod('JcGeographicMapCellPositionEventHandler', i, jm_removeAllListeners, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, [])),
        do(sup(this, 'JcBasicEventHandler', jm_removeAllListeners, []))]).

    
jmethod('JcGeographicMapCellPositionEventHandler', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_list), jm_remove, [l_eventListenerInterface])),
        do(sup(this, 'JcBasicEventHandler', jm_removeListener, [l_eventListenerInterface]))]).

    
jmethod('JcGeographicMapCellPositionEventHandler', i, jm_fireEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_fireEvent, [l_eventObject]))], []),
        for([local(l_index, send(fld(this, f_list), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            try([
                local(l_miniMapLayer, send(fld(this, f_list), jm_get, [l_index])),
                do(send(l_miniMapLayer, jm_onGeographicMapCellPositionEvent, [l_eventObject]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none)]),
        do(sup(this, 'JcBasicEventHandler', jm_fireEvent, [l_eventObject]))]).

    
jmethod('JcGeographicMapCellPositionEventHandler', i, jm_fireRemoveEvent, [l_eventObject],
    [nop,
        local(l_list, fld(this, f_eventListenerInterfaceList)),
        for([local(l_index, send(fld(this, f_list), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            try([
                local(l_miniMapLayer, send(fld(this, f_list), jm_get, [l_index])),
                do(send(l_miniMapLayer, jm_onRemoveGeographicMapCellPositionEvent, [l_eventObject]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none)]),
        local(l_eventListenerInterface, null),
        local(l_geographicMapCellPositionEventListenerInterface, null),
        local(l_size, send(l_list, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            try([
                set(l_eventListenerInterface, send(l_list, jm_get, [l_index])),
                set(l_geographicMapCellPositionEventListenerInterface, l_eventListenerInterface),
                do(send(l_geographicMapCellPositionEventListenerInterface, jm_onRemoveGeographicMapCellPositionEvent, [l_eventObject]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none)])]).

    
jmethod('JcGeographicMapCellPositionEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_geographicMapCellPositionEventListenerInterface, l_eventListenerInterface),
        do(send(l_geographicMapCellPositionEventListenerInterface, jm_onGeographicMapCellPositionEvent, [l_eventObject]))]).

