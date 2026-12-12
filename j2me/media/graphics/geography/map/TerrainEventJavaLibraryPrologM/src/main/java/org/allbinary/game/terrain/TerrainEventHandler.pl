% Generated Code Do Not Modify

jclass('JcTerrainEventHandler', 'JcBasicEventHandler', [], [f_list = null], ['hashtable' = null], 'org.allbinary.game.terrain', class).

jmethod('JcTerrainEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcTerrainEventHandler', 'hashtable'), fld(scall('JcStdUtil', jm_getInstance, []), f_NULL_TABLE))]).

    
jmethod('JcTerrainEventHandler', s, jm_init, [],
    [nop,
        set(sf('JcTerrainEventHandler', 'hashtable'), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []))]).

    
jmethod('JcTerrainEventHandler', s, jm_getInstance, [l_anyType],
    [nop,
        local(l_eventHandlerCanBeNull, send(sf('JcTerrainEventHandler', 'hashtable'), jm_get, [l_anyType])),
        if(eq(l_eventHandlerCanBeNull, null), [
            set(l_eventHandlerCanBeNull, new('JcTerrainEventHandler', [])),
            do(send(sf('JcTerrainEventHandler', 'hashtable'), jm_put, [l_anyType, l_eventHandlerCanBeNull]))], []),
        ret(l_eventHandlerCanBeNull)]).

    
jmethod('JcTerrainEventHandler', s, jnew, [],
    [ret(alloc('JcTerrainEventHandler', jinit_JcTerrainEventHandler, [], false))]).

jmethod('JcTerrainEventHandler', i, jinit_JcTerrainEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcTerrainEventHandler', i, jm_addListener, [l_terrainEventListener],
    [nop,
        if(not(send(fld(this, f_list), jm_contains, [l_terrainEventListener])), [
            do(send(fld(this, f_list), jm_add, [l_terrainEventListener]))], [])]).

    
jmethod('JcTerrainEventHandler', i, jm_removeAllListeners, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, [])),
        do(sup(this, 'JcBasicEventHandler', jm_removeAllListeners, []))]).

    
jmethod('JcTerrainEventHandler', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_list), jm_remove, [l_eventListenerInterface])),
        do(sup(this, 'JcBasicEventHandler', jm_removeListener, [l_eventListenerInterface]))]).

    
jmethod('JcTerrainEventHandler', i, jm_fireEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_fireEvent, [l_eventObject]))], []),
        for([local(l_index, send(fld(this, f_list), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            try([
                local(l_terrainEventListener, send(fld(this, f_list), jm_get, [l_index])),
                do(send(l_terrainEventListener, jm_onTerrainEvent, [l_eventObject]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none)]),
        do(sup(this, 'JcBasicEventHandler', jm_fireEvent, [l_eventObject]))]).

    
jmethod('JcTerrainEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_terrainEventListenerInterface, l_eventListenerInterface),
        do(send(l_terrainEventListenerInterface, jm_onTerrainEvent, [l_eventObject]))]).

