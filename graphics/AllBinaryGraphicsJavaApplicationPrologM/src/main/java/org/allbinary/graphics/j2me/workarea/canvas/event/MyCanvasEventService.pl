% Generated Code Do Not Modify

jclass('JcMyCanvasEventService', 'JObject', [], [], ['listenerList' = null, 'DELETE' = null, 'DUPLICATE' = null, 'SELECT' = null, 'ROTATE' = null, 'EXPLODE' = null, 'AUTOEXPLODE' = null, 'CENTER' = null], 'org.allbinary.graphics.j2me.workarea.canvas.event', class).

jmethod('JcMyCanvasEventService', s, jclinit, [],
    [nop,
        set(sf('JcMyCanvasEventService', 'listenerList'), new('JcEventListenerList', [])),
        set(sf('JcMyCanvasEventService', 'DELETE'), "delete"),
        set(sf('JcMyCanvasEventService', 'DUPLICATE'), "duplicate"),
        set(sf('JcMyCanvasEventService', 'SELECT'), "select"),
        set(sf('JcMyCanvasEventService', 'ROTATE'), "rotate"),
        set(sf('JcMyCanvasEventService', 'EXPLODE'), "explode"),
        set(sf('JcMyCanvasEventService', 'AUTOEXPLODE'), "autoExplode"),
        set(sf('JcMyCanvasEventService', 'CENTER'), "center")]).

    
jmethod('JcMyCanvasEventService', s, jnew, [],
    [ret(alloc('JcMyCanvasEventService', jinit_JcMyCanvasEventService, [], false))]).

jmethod('JcMyCanvasEventService', i, jinit_JcMyCanvasEventService, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMyCanvasEventService', s, jm_addListener, [l_listener],
    [nop,
        do(send(sf('JcMyCanvasEventService', 'listenerList'), jm_add, [send(l_listener, jm_getClass, []), l_listener]))]).

    
jmethod('JcMyCanvasEventService', s, jm_removeListener, [l_listener],
    [nop,
        do(send(sf('JcMyCanvasEventService', 'listenerList'), jm_remove, [send(l_listener, jm_getClass, []), l_listener]))]).

    
jmethod('JcMyCanvasEventService', s, jm_fire, [l_evt],
    [nop,
        local(l_listeners, send(sf('JcMyCanvasEventService', 'listenerList'), jm_getListenerList, [])),
        for([local(l_i, 0)], cmp(lt, l_i, alen(l_listeners)), [set(l_i, bin(i, add, l_i, 2))], [
            if(eq(idx(l_listeners, l_i), send(idx(l_listeners, bin(i, add, l_i, 1)), jm_getClass, [])), [
                if(eq(send(send(l_evt, jm_getCommand, []), jm_compareTo, [sf('JcMyCanvasEventService', 'DELETE')]), 0), [
                    do(send(idx(l_listeners, bin(i, add, l_i, 1)), jm_delete, [l_evt]))], [
                    if(eq(send(send(l_evt, jm_getCommand, []), jm_compareTo, [sf('JcMyCanvasEventService', 'DUPLICATE')]), 0), [
                    do(send(idx(l_listeners, bin(i, add, l_i, 1)), jm_duplicate, [l_evt]))], [
                    if(eq(send(send(l_evt, jm_getCommand, []), jm_compareTo, [sf('JcMyCanvasEventService', 'SELECT')]), 0), [
                    do(send(idx(l_listeners, bin(i, add, l_i, 1)), jm_select, [l_evt]))], [
                    if(eq(send(send(l_evt, jm_getCommand, []), jm_compareTo, [sf('JcMyCanvasEventService', 'ROTATE')]), 0), [
                    do(send(idx(l_listeners, bin(i, add, l_i, 1)), jm_rotate, [l_evt]))], [
                    if(eq(send(send(l_evt, jm_getCommand, []), jm_compareTo, [sf('JcMyCanvasEventService', 'EXPLODE')]), 0), [
                    do(send(idx(l_listeners, bin(i, add, l_i, 1)), jm_explode, [l_evt]))], [
                    if(eq(send(send(l_evt, jm_getCommand, []), jm_compareTo, [sf('JcMyCanvasEventService', 'AUTOEXPLODE')]), 0), [
                    do(send(idx(l_listeners, bin(i, add, l_i, 1)), jm_autoExplode, [l_evt]))], [
                    if(eq(send(send(l_evt, jm_getCommand, []), jm_compareTo, [sf('JcMyCanvasEventService', 'CENTER')]), 0), [
                    do(send(idx(l_listeners, bin(i, add, l_i, 1)), jm_center, [l_evt]))], [])])])])])])])], [])])]).

