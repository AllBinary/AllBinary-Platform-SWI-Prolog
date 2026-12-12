% Generated Code Do Not Modify

jclass('JcAdvancedRTSLayerUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.layer', class).

jmethod('JcAdvancedRTSLayerUtil', s, jclinit, [],
    [nop,
        set(sf('JcAdvancedRTSLayerUtil', 'instance'), new('JcAdvancedRTSLayerUtil', []))]).

jmethod('JcAdvancedRTSLayerUtil', s, jnew, [],
    [ret(alloc('JcAdvancedRTSLayerUtil', jinit_JcAdvancedRTSLayerUtil, [], false))]).

jmethod('JcAdvancedRTSLayerUtil', i, jinit_JcAdvancedRTSLayerUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAdvancedRTSLayerUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAdvancedRTSLayerUtil', 'instance'))]).

    
jmethod('JcAdvancedRTSLayerUtil', i, jm_createFakeRTSLayerHashtable, [l_baseRaceTrackGeographicMap],
    [nop,
        local(l_hashtable, send(scall('JcRTSLayerUtil', jm_getInstance, []), jm_createFakeRTSLayerHashtable, [l_baseRaceTrackGeographicMap])),
        do(send(l_hashtable, jm_put, [sf('JcWorkWaypoint', 'ID'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [50])])),
        ret(l_hashtable)]).

