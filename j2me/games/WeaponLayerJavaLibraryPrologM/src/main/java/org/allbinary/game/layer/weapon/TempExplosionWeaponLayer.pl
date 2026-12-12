% Generated Code Do Not Modify

jclass('JcTempExplosionWeaponLayer', 'JcSimpleWeaponLayer', [], [f_weaponProperties_TempExplosionWeaponLayer = null, f_timeDelayHelper = null], [], 'org.allbinary.game.layer.weapon', class).

jmethod('JcTempExplosionWeaponLayer', s, jclinit, [],
    [nop,
        do(scall('JcSimpleWeaponLayer', jclinit, []))]).

    
jmethod('JcTempExplosionWeaponLayer', s, jnew, [l_name, l_movement, l_animationInterface, l_rectangle, l_viewPosition, l_timeDelay],
    [ret(alloc('JcTempExplosionWeaponLayer', jinit_JcTempExplosionWeaponLayer, [l_name, l_movement, l_animationInterface, l_rectangle, l_viewPosition, l_timeDelay], false))]).

jmethod('JcTempExplosionWeaponLayer', i, jinit_JcTempExplosionWeaponLayer, [l_name, l_movement, l_animationInterface, l_rectangle, l_viewPosition, l_timeDelay],
    [nop,
        do(nv(this, 'JcSimpleWeaponLayer', jinit_JcSimpleWeaponLayer, [l_name, sf('JcRemoteInfo', 'REMOTE_INFO'), neg(i, 1), l_movement, l_animationInterface, scall('JcSimpleWeaponLayer', jm_createDestroyed, []), l_rectangle, l_viewPosition])),
        set(fld(this, f_weaponProperties_TempExplosionWeaponLayer), new('JcWeaponProperties', [neg(l, 1), neg(l, 1), 0, 1000, conv(s, 0)])),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [0])),
        set(fld(fld(this, f_timeDelayHelper), f_delay), l_timeDelay)]).

    
jmethod('JcTempExplosionWeaponLayer', i, jm_processTick, [l_allBinaryLayerManager],
    [nop,
        if(send(fld(this, f_timeDelayHelper), jm_isTime, [fld(scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, []), f_startTime)]), [
            do(send(send(this, jm_getCollidableInferface, []), jm_collide, [this, this])),
            set(fld(this, f_totalDamage), bin(i, add, send(this, jm_getInitDamage, []), 1))], []),
        do(sup(this, 'JcSimpleWeaponLayer', jm_processTick, [l_allBinaryLayerManager]))]).

