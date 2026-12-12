% Generated Code Do Not Modify

jclass('JcPickedUpLayerInterfaceFactory', 'JcPickedUpLayerInterfaceFactoryBase', [], [f_pickedUpLayerType = null, f_iconLayer = null, f_animationInterface = null], [], 'org.allbinary.game.layer.pickup', class).

jmethod('JcPickedUpLayerInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcPickedUpLayerInterfaceFactoryBase', jclinit, []))]).

    
jmethod('JcPickedUpLayerInterfaceFactory', s, jnew, [l_pickeUpLayerType, l_iconLayer, l_animationInterface],
    [ret(alloc('JcPickedUpLayerInterfaceFactory', jinit_JcPickedUpLayerInterfaceFactory, [l_pickeUpLayerType, l_iconLayer, l_animationInterface], false))]).

jmethod('JcPickedUpLayerInterfaceFactory', i, jinit_JcPickedUpLayerInterfaceFactory, [l_pickeUpLayerType, l_iconLayer, l_animationInterface],
    [nop,
        do(nv(this, 'JcPickedUpLayerInterfaceFactoryBase', jinit_JcPickedUpLayerInterfaceFactoryBase, [])),
        set(fld(this, f_pickedUpLayerType), l_pickeUpLayerType),
        set(fld(this, f_animationInterface), l_animationInterface),
        set(fld(this, f_iconLayer), l_iconLayer)]).

    
jmethod('JcPickedUpLayerInterfaceFactory', i, jm_getIconLayer, [],
    [nop,
        ret(fld(this, f_iconLayer))]).

    
jmethod('JcPickedUpLayerInterfaceFactory', i, jm_getAnimationInterface, [],
    [nop,
        ret(fld(this, f_animationInterface))]).

    
jmethod('JcPickedUpLayerInterfaceFactory', i, jm_getPickedUpLayerType, [],
    [nop,
        ret(fld(this, f_pickedUpLayerType))]).

