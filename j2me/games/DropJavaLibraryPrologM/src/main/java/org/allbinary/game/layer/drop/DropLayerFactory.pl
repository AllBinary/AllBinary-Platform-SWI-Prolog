% Generated Code Do Not Modify

jclass('JcDropLayerFactory', 'JObject', [], [f_list = null, f_basicArrayListUtil = null], ['DROP_LAYER_FACTORY' = null], 'org.allbinary.game.layer.drop', class).

jmethod('JcDropLayerFactory', s, jclinit, [],
    [nop,
        set(sf('JcDropLayerFactory', 'DROP_LAYER_FACTORY'), new('JcDropLayerFactory', []))]).

    
jmethod('JcDropLayerFactory', s, jnew, [],
    [ret(alloc('JcDropLayerFactory', jinit_JcDropLayerFactory, [], false))]).

jmethod('JcDropLayerFactory', i, jinit_JcDropLayerFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_basicArrayListUtil), scall('JcBasicArrayListUtil', jm_getInstance, []))]).

    
jmethod('JcDropLayerFactory', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, []))]).

    
jmethod('JcDropLayerFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDropLayerFactory', 'DROP_LAYER_FACTORY'))]).

    
jmethod('JcDropLayerFactory', i, jm_getSize, [],
    [nop,
        ret(send(fld(this, f_list), jm_size, []))]).

    
jmethod('JcDropLayerFactory', i, jm_getRandomInstance, [],
    [nop,
        ret(send(fld(this, f_basicArrayListUtil), jm_getRandom, [fld(this, f_list)]))]).

    
jmethod('JcDropLayerFactory', i, jm_add, [l_layerInterfaceFactoryInterface],
    [nop,
        do(send(fld(this, f_list), jm_add, [l_layerInterfaceFactoryInterface]))]).

    
jmethod('JcDropLayerFactory', i, jm_getList, [],
    [nop,
        ret(fld(this, f_list))]).

