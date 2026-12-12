% Generated Code Do Not Modify

jclass('JcDestroyedEventHandler', 'JcBasicEventHandler', [], [f_list = null], ['instance' = null], 'org.allbinary.game.combat.destroy.event', class).

jmethod('JcDestroyedEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcDestroyedEventHandler', 'instance'), new('JcDestroyedEventHandler', []))]).

    
jmethod('JcDestroyedEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDestroyedEventHandler', 'instance'))]).

    
jmethod('JcDestroyedEventHandler', s, jnew, [],
    [ret(alloc('JcDestroyedEventHandler', jinit_JcDestroyedEventHandler, [], false))]).

jmethod('JcDestroyedEventHandler', i, jinit_JcDestroyedEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcDestroyedEventHandler', i, jm_addListener, [l_collidableDestroyableDamageableLayer],
    [nop,
        if(not(send(fld(this, f_list), jm_contains, [l_collidableDestroyableDamageableLayer])), [
            do(send(fld(this, f_list), jm_add, [l_collidableDestroyableDamageableLayer]))], [])]).

    
jmethod('JcDestroyedEventHandler', i, jm_removeAllListeners, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, [])),
        do(sup(this, 'JcBasicEventHandler', jm_removeAllListeners, []))]).

    
jmethod('JcDestroyedEventHandler', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_list), jm_remove, [l_eventListenerInterface])),
        do(sup(this, 'JcBasicEventHandler', jm_removeListener, [l_eventListenerInterface]))]).

    
jmethod('JcDestroyedEventHandler', i, jm_fireEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_fireEvent, [l_eventObject]))], []),
        for([local(l_index, send(fld(this, f_list), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            try([
                local(l_collidableDestroyableDamageableLayer, idx(fld(fld(this, f_list), f_objectArray), l_index)),
                do(send(l_collidableDestroyableDamageableLayer, jm_onDestroyed, [l_eventObject]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none)]),
        do(sup(this, 'JcBasicEventHandler', jm_fireEvent, [l_eventObject]))]).

    
jmethod('JcDestroyedEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_destroyedEventListenerInterface, l_eventListenerInterface),
        do(send(l_destroyedEventListenerInterface, jm_onDestroyed, [l_eventObject]))]).

