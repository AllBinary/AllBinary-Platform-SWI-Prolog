% Generated Code Do Not Modify

jclass('JcRaceTrackAdjacentDropLayerFactory', 'JObject', [], [f_list = null, f_basicArrayListUtil = null], ['DROP_LAYER_FACTORY' = null], 'org.allbinary.media.graphics.geography.map.racetrack.drop', class).

jmethod('JcRaceTrackAdjacentDropLayerFactory', s, jclinit, [],
    [nop,
        set(sf('JcRaceTrackAdjacentDropLayerFactory', 'DROP_LAYER_FACTORY'), new('JcRaceTrackAdjacentDropLayerFactory', []))]).

    
jmethod('JcRaceTrackAdjacentDropLayerFactory', s, jnew, [],
    [ret(alloc('JcRaceTrackAdjacentDropLayerFactory', jinit_JcRaceTrackAdjacentDropLayerFactory, [], false))]).

jmethod('JcRaceTrackAdjacentDropLayerFactory', i, jinit_JcRaceTrackAdjacentDropLayerFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_basicArrayListUtil), scall('JcBasicArrayListUtil', jm_getInstance, []))]).

    
jmethod('JcRaceTrackAdjacentDropLayerFactory', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, []))]).

    
jmethod('JcRaceTrackAdjacentDropLayerFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRaceTrackAdjacentDropLayerFactory', 'DROP_LAYER_FACTORY'))]).

    
jmethod('JcRaceTrackAdjacentDropLayerFactory', i, jm_getSize, [],
    [nop,
        ret(send(fld(this, f_list), jm_size, []))]).

    
jmethod('JcRaceTrackAdjacentDropLayerFactory', i, jm_getRandomInstance, [],
    [nop,
        ret(send(fld(this, f_basicArrayListUtil), jm_getRandom, [fld(this, f_list)]))]).

    
jmethod('JcRaceTrackAdjacentDropLayerFactory', i, jm_add, [l_layerInterfaceFactoryInterface],
    [nop,
        do(send(fld(this, f_list), jm_add, [l_layerInterfaceFactoryInterface]))]).

