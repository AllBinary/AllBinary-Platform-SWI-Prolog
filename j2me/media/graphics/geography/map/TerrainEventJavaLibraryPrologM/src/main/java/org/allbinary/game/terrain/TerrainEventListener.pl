% Generated Code Do Not Modify

jclass('JcTerrainEventListener', 'JObject', ['JcTerrainEventListenerInterface'], [f_list = null], [], 'org.allbinary.game.terrain', class).

jmethod('JcTerrainEventListener', s, jclinit, [],
    [nop]).

jmethod('JcTerrainEventListener', s, jnew, [],
    [ret(alloc('JcTerrainEventListener', jinit_JcTerrainEventListener, [], false))]).

jmethod('JcTerrainEventListener', i, jinit_JcTerrainEventListener, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcTerrainEventListener', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcTerrainEventListener', i, jm_onTerrainEvent, [l_terrainEvent],
    [nop,
        do(send(fld(this, f_list), jm_clear, [])),
        do(send(fld(this, f_list), jm_add, [l_terrainEvent]))]).

    
jmethod('JcTerrainEventListener', i, jm_getList, [],
    [nop,
        ret(fld(this, f_list))]).

