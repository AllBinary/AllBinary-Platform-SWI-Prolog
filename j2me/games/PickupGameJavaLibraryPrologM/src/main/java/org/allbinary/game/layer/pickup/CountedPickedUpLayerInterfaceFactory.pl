% Generated Code Do Not Modify

jclass('JcCountedPickedUpLayerInterfaceFactory', 'JcPickedUpLayerInterfaceFactory', ['JcCountedPickedUpLayerInterfaceFactoryInterface'], [f_id = 0], ['NULL_COUNTED_PICKUP_LAYER_FACTORY' = null], 'org.allbinary.game.layer.pickup', class).

jmethod('JcCountedPickedUpLayerInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcPickedUpLayerInterfaceFactory', jclinit, [])),
        set(sf('JcCountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY'), new('JcCountedPickedUpLayerInterfaceFactory', [fld(scall('JcPickedUpLayerTypeFactory', jm_getInstance, []), f_NONE), sf('JcIconLayer', 'NULL_ICON_LAYER'), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])]))]).

    
jmethod('JcCountedPickedUpLayerInterfaceFactory', s, jnew, [l_pickeUpLayerType, l_iconLayer, l_animationInterface],
    [ret(alloc('JcCountedPickedUpLayerInterfaceFactory', jinit_JcCountedPickedUpLayerInterfaceFactory, [l_pickeUpLayerType, l_iconLayer, l_animationInterface], false))]).

jmethod('JcCountedPickedUpLayerInterfaceFactory', i, jinit_JcCountedPickedUpLayerInterfaceFactory, [l_pickeUpLayerType, l_iconLayer, l_animationInterface],
    [nop,
        do(nv(this, 'JcPickedUpLayerInterfaceFactory', jinit_JcPickedUpLayerInterfaceFactory, [l_pickeUpLayerType, l_iconLayer, l_animationInterface])),
        local(l_list, send(scall('JcCountedPickedUpLayerInterfaceFactoryPool', jm_getInstance, []), jm_getList, [])),
        set(fld(this, f_id), send(l_list, jm_size, [])),
        do(send(l_list, jm_add, [this]))]).

    
jmethod('JcCountedPickedUpLayerInterfaceFactory', i, jm_getNextInstance, [l_hashtable, l_x, l_y, l_z],
    [nop,
        throw(new('JcException', [fld(scall('JcCommonStrings', jm_getInstance, []), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcCountedPickedUpLayerInterfaceFactory', i, jm_getTotal, [],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcCountedPickedUpLayerInterfaceFactory', i, jm_getId, [],
    [nop,
        ret(fld(this, f_id))]).

