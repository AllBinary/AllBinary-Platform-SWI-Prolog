% Generated Code Do Not Modify

jclass('JcTrackingEventCircularStaticPool', 'JObject', [], [f_EVENT_POOL = null], ['instance' = null], 'org.allbinary.game.tracking', class).

jmethod('JcTrackingEventCircularStaticPool', s, jclinit, [],
    [nop,
        set(sf('JcTrackingEventCircularStaticPool', 'instance'), new('JcTrackingEventCircularStaticPool', []))]).

jmethod('JcTrackingEventCircularStaticPool', s, jnew, [],
    [ret(alloc('JcTrackingEventCircularStaticPool', jinit_JcTrackingEventCircularStaticPool, [], false))]).

jmethod('JcTrackingEventCircularStaticPool', i, jinit_JcTrackingEventCircularStaticPool, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_EVENT_POOL), new('JcAllBinaryEventCircularPool', [20]))]).

    
jmethod('JcTrackingEventCircularStaticPool', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTrackingEventCircularStaticPool', 'instance'))]).

    
jmethod('JcTrackingEventCircularStaticPool', i, jm_init, [],
    [nop,
        do(send(fld(this, f_EVENT_POOL), jm_initAllBinaryEventCircularPool, [new('JcTrackingEventFactory', [])]))]).

    
jmethod('JcTrackingEventCircularStaticPool', i, jm_getNextInstance, [l_layerInterface],
    [nop,
        local(l_trackingEvent, send(fld(this, f_EVENT_POOL), jm_getNextInstance, [])),
        do(send(l_trackingEvent, jm_setLayerInterfaceForCircularStaticPool, [l_layerInterface])),
        ret(l_trackingEvent)]).

