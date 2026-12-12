% Generated Code Do Not Modify

jclass('JcPlacedLayerFactory', 'JObject', [], [f_list = null, f_basicArrayListUtil = null], ['instance' = null], 'org.allbinary.game.layer.drop', class).

jmethod('JcPlacedLayerFactory', s, jclinit, [],
    [nop,
        set(sf('JcPlacedLayerFactory', 'instance'), new('JcPlacedLayerFactory', []))]).

    
jmethod('JcPlacedLayerFactory', s, jnew, [],
    [ret(alloc('JcPlacedLayerFactory', jinit_JcPlacedLayerFactory, [], false))]).

jmethod('JcPlacedLayerFactory', i, jinit_JcPlacedLayerFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_basicArrayListUtil), scall('JcBasicArrayListUtil', jm_getInstance, []))]).

    
jmethod('JcPlacedLayerFactory', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, []))]).

    
jmethod('JcPlacedLayerFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPlacedLayerFactory', 'instance'))]).

    
jmethod('JcPlacedLayerFactory', i, jm_getSize, [],
    [nop,
        ret(send(fld(this, f_list), jm_size, []))]).

    
jmethod('JcPlacedLayerFactory', i, jm_getRandomInstance, [],
    [nop,
        ret(send(fld(this, f_basicArrayListUtil), jm_getRandom, [fld(this, f_list)]))]).

    
jmethod('JcPlacedLayerFactory', i, jm_add, [l_layerInterfaceFactoryInterface],
    [nop,
        do(send(fld(this, f_list), jm_add, [l_layerInterfaceFactoryInterface]))]).

