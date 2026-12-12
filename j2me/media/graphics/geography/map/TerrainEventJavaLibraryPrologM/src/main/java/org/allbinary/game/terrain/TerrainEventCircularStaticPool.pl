% Generated Code Do Not Modify

jclass('JcTerrainEventCircularStaticPool', 'JObject', [], [f_EVENT_POOL = null], ['instance' = null], 'org.allbinary.game.terrain', class).

jmethod('JcTerrainEventCircularStaticPool', s, jclinit, [],
    [nop,
        set(sf('JcTerrainEventCircularStaticPool', 'instance'), new('JcTerrainEventCircularStaticPool', []))]).

jmethod('JcTerrainEventCircularStaticPool', s, jnew, [],
    [ret(alloc('JcTerrainEventCircularStaticPool', jinit_JcTerrainEventCircularStaticPool, [], false))]).

jmethod('JcTerrainEventCircularStaticPool', i, jinit_JcTerrainEventCircularStaticPool, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_EVENT_POOL), new('JcAllBinaryEventCircularPool', [20]))]).

    
jmethod('JcTerrainEventCircularStaticPool', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTerrainEventCircularStaticPool', 'instance'))]).

    
jmethod('JcTerrainEventCircularStaticPool', i, jm_init, [],
    [nop,
        do(send(fld(this, f_EVENT_POOL), jm_initAllBinaryEventCircularPool, [new('JcTerrainEventFactory', [])]))]).

    
jmethod('JcTerrainEventCircularStaticPool', i, jm_getNext, [l_basicTerrainInfo],
    [nop,
        local(l_trackingEvent, send(fld(this, f_EVENT_POOL), jm_getNextInstance, [])),
        do(send(l_trackingEvent, jm_setBasicTerrainInfoForCircularStaticPool, [l_basicTerrainInfo])),
        ret(l_trackingEvent)]).

