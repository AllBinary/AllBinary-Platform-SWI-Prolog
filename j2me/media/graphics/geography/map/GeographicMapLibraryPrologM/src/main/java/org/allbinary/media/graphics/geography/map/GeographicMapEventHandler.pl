% Generated Code Do Not Modify

jclass('JcGeographicMapEventHandler', 'JcBasicEventHandler', [], [f_list = null], ['instance' = null], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcGeographicMapEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcGeographicMapEventHandler', 'instance'), new('JcGeographicMapEventHandler', []))]).

    
jmethod('JcGeographicMapEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGeographicMapEventHandler', 'instance'))]).

    
jmethod('JcGeographicMapEventHandler', s, jnew, [],
    [ret(alloc('JcGeographicMapEventHandler', jinit_JcGeographicMapEventHandler, [], false))]).

jmethod('JcGeographicMapEventHandler', i, jinit_JcGeographicMapEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcGeographicMapEventHandler', i, jm_addListener, [l_gameLayer],
    [nop,
        if(not(send(fld(this, f_list), jm_contains, [l_gameLayer])), [
            do(send(fld(this, f_list), jm_add, [l_gameLayer]))], [])]).

    
jmethod('JcGeographicMapEventHandler', i, jm_removeAllListeners, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, [])),
        do(sup(this, 'JcBasicEventHandler', jm_removeAllListeners, []))]).

    
jmethod('JcGeographicMapEventHandler', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_list), jm_remove, [l_eventListenerInterface])),
        do(sup(this, 'JcBasicEventHandler', jm_removeListener, [l_eventListenerInterface]))]).

    
jmethod('JcGeographicMapEventHandler', i, jm_fireEvent, [],
    [nop,
        for([local(l_index, send(fld(this, f_list), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            try([
                local(l_gameLayer, send(fld(this, f_list), jm_get, [l_index])),
                do(send(l_gameLayer, jm_move, []))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none)])]).

