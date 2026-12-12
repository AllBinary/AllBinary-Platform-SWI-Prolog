% Generated Code Do Not Modify

jclass('JcMineCountedPickedUpLayerInterfaceFactory', 'JcCountedPickedUpLayerInterfaceFactory', [], [f_weaponLayerCircularStaticPool = null, f_weaponProperties = null, f_smallIntegerSingletonFactory = null], ['pickedUpLayerInterfaceFactoryInterface' = null], 'org.allbinary.game.ag.layer.weapon.mine', class).

jmethod('JcMineCountedPickedUpLayerInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcCountedPickedUpLayerInterfaceFactory', jclinit, [])),
        set(sf('JcMineCountedPickedUpLayerInterfaceFactory', 'pickedUpLayerInterfaceFactoryInterface'), sf('JcCountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY'))]).

    
jmethod('JcMineCountedPickedUpLayerInterfaceFactory', s, jm_init, [],
    [nop,
        set(sf('JcMineCountedPickedUpLayerInterfaceFactory', 'pickedUpLayerInterfaceFactoryInterface'), new('JcMineCountedPickedUpLayerInterfaceFactory', []))]).

    
jmethod('JcMineCountedPickedUpLayerInterfaceFactory', s, jnew, [],
    [ret(alloc('JcMineCountedPickedUpLayerInterfaceFactory', jinit_JcMineCountedPickedUpLayerInterfaceFactory, [], false))]).

jmethod('JcMineCountedPickedUpLayerInterfaceFactory', i, jinit_JcMineCountedPickedUpLayerInterfaceFactory, [],
    [nop,
        do(nv(this, 'JcCountedPickedUpLayerInterfaceFactory', jinit_JcCountedPickedUpLayerInterfaceFactory, [fld(scall('JcPickedUpLayerTypeFactory', jm_getInstance, []), f_MINE), scall('JcIconLayerFactory', jm_getInstance, [send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(scall('JcMineWeaponResources', jm_getInstance, []), f_DROP_ICON_RESOURCE)]), jm_getInstance, [0]), 10, 10]), send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(scall('JcMineWeaponResources', jm_getInstance, []), f_DROP_RESOURCE)]), jm_getInstance, [0])])),
        set(fld(this, f_weaponLayerCircularStaticPool), scall('JcMineLayerCircularStaticPool', jm_getInstance, [])),
        set(fld(this, f_weaponProperties), new('JcWeaponProperties', [neg(l, 1), neg(l, 1), 0, 8000, conv(s, 10)])),
        set(fld(this, f_smallIntegerSingletonFactory), scall('JcSmallIntegerSingletonFactory', jm_getInstance, []))]).

    
jmethod('JcMineCountedPickedUpLayerInterfaceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMineCountedPickedUpLayerInterfaceFactory', 'pickedUpLayerInterfaceFactoryInterface'))]).

    
jmethod('JcMineCountedPickedUpLayerInterfaceFactory', i, jm_getTotal, [],
    [nop,
        ret(3)]).

    
jmethod('JcMineCountedPickedUpLayerInterfaceFactory', i, jm_getNextInstance, [l_hashtable, l_x, l_y, l_z],
    [nop,
        if(any([and(ne(l_hashtable, null), not(inst(l_hashtable, 'JcABHashtable')))]), [ret(sup(this, 'JcCountedPickedUpLayerInterfaceFactory', jm_getNextInstance, [l_hashtable, l_x, l_y, l_z]))], []),
        local(l_sourceLayerInterface, send(l_hashtable, jm_get, [send(fld(this, f_smallIntegerSingletonFactory), jm_getAt, [0])])),
        local(l_angle, send(l_hashtable, jm_get, [send(fld(this, f_smallIntegerSingletonFactory), jm_getAt, [1])])),
        local(l_scoreableInterface, l_sourceLayerInterface),
        ret(send(fld(this, f_weaponLayerCircularStaticPool), jm_getInstanceWeaponLayer, [l_sourceLayerInterface, l_x, l_y, l_z, send(l_angle, jm_intValue, []), 0, fld(this, f_weaponProperties), l_scoreableInterface]))]).

