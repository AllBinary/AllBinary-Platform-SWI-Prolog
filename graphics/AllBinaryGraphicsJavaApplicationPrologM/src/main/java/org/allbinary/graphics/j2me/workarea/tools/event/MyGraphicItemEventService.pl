% Generated Code Do Not Modify

jclass('JcMyGraphicItemEventService', 'JObject', [], [], ['listenerList' = null, 'DELETE' = null, 'DESELECT' = null, 'SELECT' = null, 'DUPLICATE' = null, 'ROTATE' = null], 'org.allbinary.graphics.j2me.workarea.tools.event', class).

jmethod('JcMyGraphicItemEventService', s, jclinit, [],
    [nop,
        set(sf('JcMyGraphicItemEventService', 'listenerList'), new('JcEventListenerList', [])),
        set(sf('JcMyGraphicItemEventService', 'DELETE'), "delete"),
        set(sf('JcMyGraphicItemEventService', 'DESELECT'), "deselect"),
        set(sf('JcMyGraphicItemEventService', 'SELECT'), "select"),
        set(sf('JcMyGraphicItemEventService', 'DUPLICATE'), "duplicate"),
        set(sf('JcMyGraphicItemEventService', 'ROTATE'), "rotate")]).

    
jmethod('JcMyGraphicItemEventService', s, jnew, [],
    [ret(alloc('JcMyGraphicItemEventService', jinit_JcMyGraphicItemEventService, [], false))]).

jmethod('JcMyGraphicItemEventService', i, jinit_JcMyGraphicItemEventService, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMyGraphicItemEventService', s, jm_addListener, [l_listener],
    [nop,
        do(send(sf('JcMyGraphicItemEventService', 'listenerList'), jm_add, [send(l_listener, jm_getClass, []), l_listener]))]).

    
jmethod('JcMyGraphicItemEventService', s, jm_removeListener, [l_listener],
    [nop,
        do(send(sf('JcMyGraphicItemEventService', 'listenerList'), jm_remove, [send(l_listener, jm_getClass, []), l_listener]))]).

    
jmethod('JcMyGraphicItemEventService', s, jm_fire, [l_evt],
    [nop,
        local(l_listeners, send(sf('JcMyGraphicItemEventService', 'listenerList'), jm_getListenerList, [])),
        for([local(l_i, 0)], cmp(lt, l_i, alen(l_listeners)), [set(l_i, bin(i, add, l_i, 2))], [
            if(eq(idx(l_listeners, l_i), send(idx(l_listeners, bin(i, add, l_i, 1)), jm_getClass, [])), [
                if(eq(send(send(l_evt, jm_getCommand, []), jm_compareTo, [sf('JcMyGraphicItemEventService', 'SELECT')]), 0), [
                    do(send(idx(l_listeners, bin(i, add, l_i, 1)), jm_highlight, [l_evt]))], [
                    if(eq(send(send(l_evt, jm_getCommand, []), jm_compareTo, [sf('JcMyGraphicItemEventService', 'DESELECT')]), 0), [
                    do(send(idx(l_listeners, bin(i, add, l_i, 1)), jm_deselect, [l_evt]))], [
                    if(eq(send(send(l_evt, jm_getCommand, []), jm_compareTo, [sf('JcMyGraphicItemEventService', 'DELETE')]), 0), [
                    do(send(idx(l_listeners, bin(i, add, l_i, 1)), jm_delete, [l_evt]))], [
                    if(eq(send(send(l_evt, jm_getCommand, []), jm_compareTo, [sf('JcMyGraphicItemEventService', 'DUPLICATE')]), 0), [
                    do(send(idx(l_listeners, bin(i, add, l_i, 1)), jm_duplicate, [l_evt]))], [
                    if(eq(send(send(l_evt, jm_getCommand, []), jm_compareTo, [sf('JcMyGraphicItemEventService', 'ROTATE')]), 0), [
                    do(send(idx(l_listeners, bin(i, add, l_i, 1)), jm_rotate, [l_evt]))], [])])])])])], [])])]).

