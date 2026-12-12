% Generated Code Do Not Modify

jclass('JcMineLayer', 'JcSimpleWeaponLayer', [], [f_viewPositionEventHandler = null], ['NAME' = null], 'org.allbinary.game.ag.layer.weapon.mine', class).

jmethod('JcMineLayer', s, jclinit, [],
    [nop,
        do(scall('JcSimpleWeaponLayer', jclinit, [])),
        set(sf('JcMineLayer', 'NAME'), "MineLayer")]).

    
jmethod('JcMineLayer', s, jnew, [l_viewPosition],
    [ret(alloc('JcMineLayer', jinit_JcMineLayer, [l_viewPosition], false))]).

jmethod('JcMineLayer', i, jinit_JcMineLayer, [l_viewPosition],
    [nop,
        do(nv(this, 'JcSimpleWeaponLayer', jinit_JcSimpleWeaponLayer, [sf('JcMineLayer', 'NAME'), sf('JcRemoteInfo', 'REMOTE_INFO'), neg(i, 1), send(scall('JcNoMovementFactory', jm_getInstance, []), jm_getMovmentInstance, []), send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(scall('JcMineWeaponResources', jm_getInstance, []), f_RESOURCE)]), jm_getInstance, [0]), scall('JcSimpleWeaponLayer', jm_createDestroyed, []), new('JcRectangle', [fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO), 10, 10]), l_viewPosition])),
        set(fld(this, f_viewPositionEventHandler), scall('JcViewPositionEventHandler', jm_getInstance, []))]).

    
jmethod('JcMineLayer', i, jm_initXYZ, [l_x, l_y, l_z],
    [nop,
        do(send(this, jm_setPosition, [bin(i, add, l_x, 5), bin(i, add, l_y, 5), l_z])),
        do(send(fld(this, f_viewPositionEventHandler), jm_addListener, [this])),
        do(send(scall('JcSecondaryPlayerQueueFactory', jm_getInstance, []), jm_add, [scall('JcDropWeaponSound', jm_getInstance, [])]))]).

    
jmethod('JcMineLayer', i, jm_damage, [l_damage, l_damageType],
    [nop,
        set(fld(this, f_totalDamage), bin(i, add, send(this, jm_getInitDamage, []), 1))]).

    
jmethod('JcMineLayer', i, jm_getDamage, [l_damageType],
    [nop,
        do(sup(this, 'JcSimpleWeaponLayer', jm_getDamage, [l_damageType])),
        ret(send(this, jm_getInitDamage, []))]).

    
jmethod('JcMineLayer', i, jm_setDestroyed, [l_destroyed],
    [nop,
        do(sup(this, 'JcSimpleWeaponLayer', jm_setDestroyed, [l_destroyed])),
        if(send(this, jm_isDestroyed, []), [
            do(send(fld(this, f_viewPositionEventHandler), jm_removeListener, [this]))], [])]).

