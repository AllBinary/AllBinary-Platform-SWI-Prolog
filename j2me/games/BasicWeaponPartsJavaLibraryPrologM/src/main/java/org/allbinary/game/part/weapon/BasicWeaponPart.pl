% Generated Code Do Not Modify

jclass('JcBasicWeaponPart', 'JObject', ['JcPartInterface', 'JcSalvoInterface'], [f_animationInterface = null, f_ownerLayerInterface = null, f_weaponProperties = null, f_scoreableInterface = null, f_relativeRelationship = null], ['NULL_BASIC_WEAPON_PART' = null], 'org.allbinary.game.part.weapon', class).

jmethod('JcBasicWeaponPart', s, jclinit, [],
    [nop,
        set(sf('JcBasicWeaponPart', 'NULL_BASIC_WEAPON_PART'), scall('JcBasicWeaponPart', jm_createBasicWeaponPart, [send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])]))]).

    
jmethod('JcBasicWeaponPart', s, jm_createBasicWeaponPart, [l_animationInterface],
    [nop,
        ret(new('JcBasicWeaponPart', [l_animationInterface, sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER'), sf('JcWeaponProperties', 'NULL_WEAPON_PROPERTIES'), scall('JcNoScoreable', jm_getInstance, []), sf('JcRelativeRelationship', 'NULL_RELATIVE_RELATIONSHIP')]))]).

    
jmethod('JcBasicWeaponPart', s, jnew, [l_animationInterface, l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship],
    [ret(alloc('JcBasicWeaponPart', jinit_JcBasicWeaponPart, [l_animationInterface, l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship], false))]).

jmethod('JcBasicWeaponPart', i, jinit_JcBasicWeaponPart, [l_animationInterface, l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_animationInterface), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])),
        set(fld(this, f_ownerLayerInterface), sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER')),
        set(fld(this, f_weaponProperties), sf('JcWeaponProperties', 'NULL_WEAPON_PROPERTIES')),
        set(fld(this, f_scoreableInterface), scall('JcNoScoreable', jm_getInstance, [])),
        set(fld(this, f_relativeRelationship), sf('JcRelativeRelationship', 'NULL_RELATIVE_RELATIONSHIP')),
        do(send(this, jm_init, [l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship])),
        do(send(this, jm_setAnimationInterface, [l_animationInterface]))]).

    
jmethod('JcBasicWeaponPart', i, jm_init, [l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship],
    [nop,
        do(send(this, jm_setOwnerLayerInterface, [l_sourceLayerInterface])),
        do(send(this, jm_setWeaponProperties, [l_weaponProperties])),
        set(fld(this, f_scoreableInterface), l_scoreableInterface),
        set(fld(this, f_relativeRelationship), l_relativeRelationship)]).

    
jmethod('JcBasicWeaponPart', i, jm_process, [l_allbinaryLayerManager, l_angle, l_otherAngle],
    [nop,
        do(send(this, jm_processScore, [l_allbinaryLayerManager, l_angle, l_otherAngle, send(this, jm_getWeaponProperties, []), fld(this, f_scoreableInterface)]))]).

    
jmethod('JcBasicWeaponPart', i, jm_processScore, [l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface],
    [nop,
        throw(new('JcException', [fld(scall('JcCommonStrings', jm_getInstance, []), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcBasicWeaponPart', i, jm_getOwnerLayerInterface, [],
    [nop,
        ret(fld(this, f_ownerLayerInterface))]).

    
jmethod('JcBasicWeaponPart', i, jm_setOwnerLayerInterface, [l_ownerLayerInterface],
    [nop,
        set(fld(this, f_ownerLayerInterface), l_ownerLayerInterface)]).

    
jmethod('JcBasicWeaponPart', i, jm_getAnimationInterface, [],
    [nop,
        ret(fld(this, f_animationInterface))]).

    
jmethod('JcBasicWeaponPart', i, jm_setAnimationInterface, [l_animationInterface],
    [nop,
        set(fld(this, f_animationInterface), l_animationInterface)]).

    
jmethod('JcBasicWeaponPart', i, jm_paint, [l_graphics],
    [nop,
        local(l_viewPosition, send(send(this, jm_getOwnerLayerInterface, []), jm_getViewPosition, [])),
        local(l_viewX, send(l_viewPosition, jm_getX, [])),
        local(l_viewY, send(l_viewPosition, jm_getY, [])),
        do(send(fld(this, f_animationInterface), jm_paintXY, [l_graphics, l_viewX, l_viewY]))]).

    
jmethod('JcBasicWeaponPart', i, jm_paintThreed, [l_graphics],
    [nop]).

    
jmethod('JcBasicWeaponPart', i, jm_getWeaponProperties, [],
    [nop,
        ret(fld(this, f_weaponProperties))]).

    
jmethod('JcBasicWeaponPart', i, jm_setWeaponProperties, [l_weaponProperties],
    [nop,
        set(fld(this, f_weaponProperties), l_weaponProperties)]).

