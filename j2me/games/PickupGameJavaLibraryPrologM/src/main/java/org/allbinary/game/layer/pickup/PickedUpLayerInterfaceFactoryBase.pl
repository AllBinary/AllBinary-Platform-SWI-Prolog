% Generated Code Do Not Modify

jclass('JcPickedUpLayerInterfaceFactoryBase', 'JObject', ['JcPickedUpLayerInterfaceFactoryInterface'], [], ['NULL_PICKED_UP_LAYER_FACTORY_BASE' = null], 'org.allbinary.game.layer.pickup', class).

jmethod('JcPickedUpLayerInterfaceFactoryBase', s, jclinit, [],
    [nop,
        set(sf('JcPickedUpLayerInterfaceFactoryBase', 'NULL_PICKED_UP_LAYER_FACTORY_BASE'), new('JcPickedUpLayerInterfaceFactoryBase', []))]).

jmethod('JcPickedUpLayerInterfaceFactoryBase', s, jnew, [],
    [ret(alloc('JcPickedUpLayerInterfaceFactoryBase', jinit_JcPickedUpLayerInterfaceFactoryBase, [], false))]).

jmethod('JcPickedUpLayerInterfaceFactoryBase', i, jinit_JcPickedUpLayerInterfaceFactoryBase, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPickedUpLayerInterfaceFactoryBase', i, jm_getIconLayer, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcPickedUpLayerInterfaceFactoryBase', i, jm_getAnimationInterface, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcPickedUpLayerInterfaceFactoryBase', i, jm_getPickedUpLayerType, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

