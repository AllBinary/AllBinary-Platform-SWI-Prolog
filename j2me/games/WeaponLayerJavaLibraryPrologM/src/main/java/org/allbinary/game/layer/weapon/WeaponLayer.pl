% Generated Code Do Not Modify

jclass('JcWeaponLayer', 'JcMultiPlayerGameLayer', ['JcTickableInterface'], [f_animationInterface = null, f_initAnimationInterface = null, f_destroyedAnimationInterface = null, f_sourceLayerInterface = null, f_totalDamage = 0, f_initDamage = 0, f_destroyed = false, f_scoreableInterface = null, f_movement = null, f_weaponProperties = null, f_multiPlayerType = 0, f_collidableWeaponBehavior = null], [], 'org.allbinary.game.layer.weapon', class).

jmethod('JcWeaponLayer', s, jclinit, [],
    [nop,
        do(scall('JcMultiPlayerGameLayer', jclinit, []))]).

    
jmethod('JcWeaponLayer', s, jnew, [l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition],
    [ret(alloc('JcWeaponLayer', jinit_JcWeaponLayer, [l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition], false))]).

jmethod('JcWeaponLayer', i, jinit_JcWeaponLayer, [l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition],
    [nop,
        do(nv(this, 'JcMultiPlayerGameLayer', jinit_JcMultiPlayerGameLayer, [l_remoteInfo, fld(scall('JcBasicGroupFactory', jm_getInstance, []), f_NONE_ARRAY), l_name, l_rectangle, l_viewPosition])),
        set(fld(this, f_animationInterface), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])),
        set(fld(this, f_sourceLayerInterface), sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER')),
        set(fld(this, f_destroyed), true),
        set(fld(this, f_scoreableInterface), scall('JcNoScoreable', jm_getInstance, [])),
        set(fld(this, f_weaponProperties), sf('JcWeaponProperties', 'NULL_WEAPON_PROPERTIES')),
        set(fld(this, f_collidableWeaponBehavior), scall('JcCollidableWeaponBehavior', jm_getNullInstance, [])),
        set(fld(this, f_initAnimationInterface), l_animationInterface),
        do(send(this, jm_setAnimationInterface, [l_animationInterface])),
        set(fld(this, f_destroyedAnimationInterface), l_destroyedAnimationInterface),
        set(fld(this, f_movement), l_movement),
        set(fld(this, f_multiPlayerType), l_multiPlayerType)]).

    
jmethod('JcWeaponLayer', i, jm_setCollidableInferface, [l_collidableInferface],
    [nop,
        do(sup(this, 'JcMultiPlayerGameLayer', jm_setCollidableInferface, [l_collidableInferface])),
        set(fld(this, f_collidableWeaponBehavior), send(this, jm_getCollidableInferface, []))]).

    
jmethod('JcWeaponLayer', i, jm_initXYZ, [l_x, l_y, l_z],
    [nop,
        set(fld(this, f_x), l_x),
        set(fld(this, f_y), l_y),
        set(fld(this, f_z), l_z)]).

    
jmethod('JcWeaponLayer', i, jm_init, [l_sourceLayerInterface, l_angle, l_otherAngle, l_weaponProperties, l_scoreable],
    [nop,
        do(send(this, jm_setWeaponPropertiesP, [l_weaponProperties])),
        do(send(this, jm_setReadyForExplosion, [false])),
        do(send(this, jm_setAnimationInterface, [send(this, jm_getInitAnimationInterfaceP, [])])),
        do(send(this, jm_setOwnerLayerInterface, [l_sourceLayerInterface])),
        do(send(fld(this, f_collidableWeaponBehavior), jm_init, [l_sourceLayerInterface])),
        do(send(this, jm_setGroupInterfaces, [])),
        if(ne(l_scoreable, null), [
            set(fld(this, f_scoreableInterface), l_scoreable)], []),
        set(fld(this, f_totalDamage), 0),
        set(fld(this, f_initDamage), send(l_weaponProperties, jm_getDamage, [])),
        do(send(this, jm_setDestroyed, [false])),
        do(send(fld(this, f_movement), jm_init, [send(l_weaponProperties, jm_getSpeed, []), l_angle, l_otherAngle]))]).

    
jmethod('JcWeaponLayer', i, jm_setGroupInterfaces, [],
    [nop,
        local(l_basicGroupFactory, scall('JcBasicGroupFactory', jm_getInstance, [])),
        if(eq(idx(send(fld(this, f_sourceLayerInterface), jm_getGroupInterface, []), 0), fld(l_basicGroupFactory, f_ENEMY)), [
            do(send(this, jm_setGroupInterface, [fld(l_basicGroupFactory, f_ENEMY_ARRAY)]))], [
            do(send(this, jm_setGroupInterface, [send(fld(this, f_sourceLayerInterface), jm_getGroupInterface, [])]))])]).

    
jmethod('JcWeaponLayer', i, jm_processTick, [l_allBinaryLayerManager],
    [nop,
        if(and(send(this, jm_isExhausted, []), not(send(this, jm_isDestroyed, []))), [
            if(send(this, jm_isReadyForExplosion, []), [
                local(l_indexedAnimationInterface, send(this, jm_getAnimationInterface, [])),
                local(l_currentFrame, send(l_indexedAnimationInterface, jm_getFrame, [])),
                if(cmp(lt, l_currentFrame, bin(i, sub, send(l_indexedAnimationInterface, jm_getAnimationSize, []), 1)), [
                    do(send(l_indexedAnimationInterface, jm_nextFrame, []))], [
                    do(send(this, jm_setDestroyed, [true]))])], [
                local(l_collidableWeaponBehavior, send(this, jm_getCollidableInferface, [])),
                if(send(l_collidableWeaponBehavior, jm_isCollided, []), [
                    do(send(this, jm_setAnimationInterface, [fld(this, f_destroyedAnimationInterface)])),
                    do(send(send(this, jm_getMovement, []), jm_stop, [])),
                    do(send(this, jm_setReadyForExplosion, [true]))], [
                    do(send(this, jm_setDestroyed, [true]))])])], []),
        do(send(fld(this, f_movement), jm_process, [this])),
        set(fld(this, f_totalDamage), bin(i, add, fld(this, f_totalDamage), conv(i, send(fld(this, f_weaponProperties), jm_getDissipation, []))))]).

    
jmethod('JcWeaponLayer', i, jm_isDestroyed, [],
    [nop,
        ret(fld(this, f_destroyed))]).

    
jmethod('JcWeaponLayer', i, jm_damage, [l_damage, l_damageType],
    [nop,
        set(fld(this, f_totalDamage), bin(i, add, fld(this, f_totalDamage), bin(i, mul, l_damage, l_damage)))]).

    
jmethod('JcWeaponLayer', i, jm_givePoints, [l_total],
    [nop,
        do(send(fld(this, f_scoreableInterface), jm_addPoints, [bin(i, mul, send(scall('JcGameConfigurationUtil', jm_getInstance, []), jm_getCompetitionValue, []), l_total)]))]).

    
jmethod('JcWeaponLayer', i, jm_isExhausted, [],
    [nop,
        if(or(cmp(gt, fld(this, f_totalDamage), send(this, jm_getInitDamage, [])), cmp(lt, fld(this, f_totalDamage), 0)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcWeaponLayer', i, jm_getDamage, [l_damageType],
    [nop,
        if(not(send(this, jm_isExhausted, [])), [
            local(l_total, bin(i, sub, send(this, jm_getInitDamage, []), fld(this, f_totalDamage))),
            do(send(this, jm_givePoints, [l_total])),
            ret(l_total)], []),
        ret(0)]).

    
jmethod('JcWeaponLayer', i, jm_setDestroyed, [l_destroyed],
    [nop,
        set(fld(this, f_destroyed), l_destroyed),
        if(send(this, jm_isDestroyed, []), [
            set(fld(this, f_scoreableInterface), scall('JcNoScoreable', jm_getInstance, [])),
            do(send(scall('JcDestroyedLayerProcessor', jm_getInstance, []), jm_add, [this]))], [])]).

    
jmethod('JcWeaponLayer', i, jm_getInitDamage, [],
    [nop,
        ret(fld(this, f_initDamage))]).

    
jmethod('JcWeaponLayer', i, jm_setAnimationInterface, [l_animationInterface],
    [nop,
        set(fld(this, f_animationInterface), l_animationInterface)]).

    
jmethod('JcWeaponLayer', i, jm_getAnimationInterface, [],
    [nop,
        ret(fld(this, f_animationInterface))]).

    
jmethod('JcWeaponLayer', i, jm_getInitAnimationInterfaceP, [],
    [nop,
        ret(fld(this, f_initAnimationInterface))]).

    
jmethod('JcWeaponLayer', i, jm_setInitAnimationInterfaceP, [l_initAnimationInterface],
    [nop,
        set(fld(this, f_initAnimationInterface), l_initAnimationInterface)]).

    
jmethod('JcWeaponLayer', i, jm_getDestroyedAnimationInterface, [],
    [nop,
        ret(fld(this, f_destroyedAnimationInterface))]).

    
jmethod('JcWeaponLayer', i, jm_getOwnerLayerInterface, [],
    [nop,
        ret(fld(this, f_sourceLayerInterface))]).

    
jmethod('JcWeaponLayer', i, jm_setOwnerLayerInterface, [l_sourceLayerInterface],
    [nop,
        set(fld(this, f_sourceLayerInterface), l_sourceLayerInterface)]).

    
jmethod('JcWeaponLayer', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcMultiPlayerGameLayer', jm_paint, [l_graphics]))], []),
        local(l_viewPosition, send(this, jm_getViewPosition, [])),
        do(send(fld(this, f_animationInterface), jm_paintXY, [l_graphics, bin(i, sub, send(l_viewPosition, jm_getX, []), send(this, jm_getHalfWidth, [])), bin(i, sub, send(l_viewPosition, jm_getY, []), send(this, jm_getHalfHeight, []))]))]).

    
jmethod('JcWeaponLayer', i, jm_paintThreed, [l_graphics],
    [nop,
        local(l_viewPosition, send(this, jm_getViewPosition, [])),
        do(send(fld(this, f_animationInterface), jm_paintThreedXYZ, [l_graphics, bin(i, sub, send(l_viewPosition, jm_getX, []), send(this, jm_getHalfWidth, [])), bin(i, sub, send(l_viewPosition, jm_getY, []), send(this, jm_getHalfHeight, [])), bin(i, sub, send(l_viewPosition, jm_getZ, []), send(this, jm_getHalfDepth, []))]))]).

    
jmethod('JcWeaponLayer', i, jm_getMovement, [],
    [nop,
        ret(fld(this, f_movement))]).

    
jmethod('JcWeaponLayer', i, jm_setMovement, [l_movement],
    [nop,
        set(fld(this, f_movement), l_movement)]).

    
jmethod('JcWeaponLayer', i, jm_getType, [],
    [nop,
        ret(scall('JcWeaponLayer', jm_getStaticType, []))]).

    
jmethod('JcWeaponLayer', s, jm_getStaticType, [],
    [nop,
        ret(0)]).

    
jmethod('JcWeaponLayer', i, jm_getMultiPlayerType, [],
    [nop,
        ret(fld(this, f_multiPlayerType))]).

    
jmethod('JcWeaponLayer', i, jm_setWeaponPropertiesP, [l_weaponProperties],
    [nop,
        set(fld(this, f_weaponProperties), l_weaponProperties)]).

    
jmethod('JcWeaponLayer', i, jm_getWeaponPropertiesP, [],
    [nop,
        ret(fld(this, f_weaponProperties))]).

    
jmethod('JcWeaponLayer', i, jm_implmentsTickableInterface, [],
    [nop,
        ret(true)]).

    
jmethod('JcWeaponLayer', i, jm_set, [l_gl],
    [nop,
        do(send(fld(this, f_initAnimationInterface), jm_set, [l_gl]))]).

