% Generated Code Do Not Modify

jclass('JcDestroyEventCircularStaticPool', 'JObject', [], [f_EVENT_POOL = null], ['instance' = null], 'org.allbinary.game.combat.destroy.event', class).

jmethod('JcDestroyEventCircularStaticPool', s, jclinit, [],
    [nop,
        set(sf('JcDestroyEventCircularStaticPool', 'instance'), new('JcDestroyEventCircularStaticPool', []))]).

    
jmethod('JcDestroyEventCircularStaticPool', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDestroyEventCircularStaticPool', 'instance'))]).

    
jmethod('JcDestroyEventCircularStaticPool', s, jnew, [],
    [ret(alloc('JcDestroyEventCircularStaticPool', jinit_JcDestroyEventCircularStaticPool, [], false))]).

jmethod('JcDestroyEventCircularStaticPool', i, jinit_JcDestroyEventCircularStaticPool, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_EVENT_POOL), new('JcAllBinaryEventCircularPool', [20]))]).

    
jmethod('JcDestroyEventCircularStaticPool', i, jm_init, [l_combatGameCanvas],
    [nop,
        do(send(fld(this, f_EVENT_POOL), jm_initAllBinaryEventCircularPool, [new('JcDestroyEventFactory', [l_combatGameCanvas])]))]).

    
jmethod('JcDestroyEventCircularStaticPool', i, jm_getInstanceForLayer, [l_layerInterface],
    [nop,
        local(l_destroyedEvent, send(fld(this, f_EVENT_POOL), jm_getNextInstance, [])),
        do(send(l_destroyedEvent, jm_setLayerInterfaceForCircularStaticPool, [l_layerInterface])),
        ret(l_destroyedEvent)]).

