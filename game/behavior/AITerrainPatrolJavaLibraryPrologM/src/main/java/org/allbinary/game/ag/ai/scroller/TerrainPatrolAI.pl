% Generated Code Do Not Modify

jclass('JcTerrainPatrolAI', 'JcPacePatrolAI', [], [f_terrainEventListener = null, f_DOWN = null, f_CLIFF = null], [], 'org.allbinary.game.ag.ai.scroller', class).

jmethod('JcTerrainPatrolAI', s, jclinit, [],
    [nop,
        do(scall('JcPacePatrolAI', jclinit, []))]).

    
jmethod('JcTerrainPatrolAI', s, jnew, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcTerrainPatrolAI', jinit_JcTerrainPatrolAI, [l_hashtable, l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcTerrainPatrolAI', i, jinit_JcTerrainPatrolAI, [l_hashtable, l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcPacePatrolAI', jinit_JcPacePatrolAI, [l_hashtable, l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_terrainEventListener), new('JcTerrainEventListener', [])),
        set(fld(this, f_DOWN), fld(scall('JcAngleFactory', jm_getInstance, []), f_DOWN)),
        set(fld(this, f_CLIFF), new('JcBasicTerrainInfo', [fld(this, f_DOWN)])),
        do(send(scall('JcTerrainEventHandler', jm_getInstance, [l_ownerLayerInterface]), jm_addListener, [fld(this, f_terrainEventListener)])),
        do(send(fld(this, f_terrainEventListener), jm_onTerrainEvent, [send(scall('JcTerrainEventCircularStaticPool', jm_getInstance, []), jm_getNext, [fld(this, f_CLIFF)])]))]).

    
jmethod('JcTerrainPatrolAI', i, jm_update, [],
    [nop,
        do(sup(this, 'JcPacePatrolAI', jm_update, [])),
        do(send(this, jm_changeDirectionIfCliffReached, []))]).

    
jmethod('JcTerrainPatrolAI', i, jm_changeDirectionIfCliffReached, [],
    [nop,
        local(l_list, send(fld(this, f_terrainEventListener), jm_getList, [])),
        local(l_size, send(l_list, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_terrainEvent, send(l_list, jm_removeAt, [l_index])),
            local(l_basicTerrainInfo, send(l_terrainEvent, jm_getBasicTerrainInfo, [])),
            local(l_angle, send(l_basicTerrainInfo, jm_getAngle, [])),
            if(eq(l_angle, fld(this, f_DOWN)), [
                do(send(this, jm_nextDirection, [])),
                if(not(fld(this, f_isFollowLimitedByTerrain)), [
                    do(send(fld(this, f_logUtil), jm_putF, ["Following Limited", this, "onTerrainEvent"])),
                    set(fld(this, f_isFollowLimitedByTerrain), true)], [])], [])])]).

