% Generated Code Do Not Modify

jclass('JcBasicProjectileWeaponPart', 'JcBasicWeaponPart', [], [f_weaponLayerCircularStaticPool = null], [], 'org.allbinary.game.part.weapon', class).

jmethod('JcBasicProjectileWeaponPart', s, jclinit, [],
    [nop,
        do(scall('JcBasicWeaponPart', jclinit, []))]).

    
jmethod('JcBasicProjectileWeaponPart', s, jm_createBasicProjectileWeaponPart, [l_animationInterface, l_weaponLayerCircularStaticPool],
    [nop,
        ret(new('JcBasicProjectileWeaponPart', [l_animationInterface, sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER'), l_weaponLayerCircularStaticPool, sf('JcWeaponProperties', 'NULL_WEAPON_PROPERTIES'), scall('JcNoScoreable', jm_getInstance, []), sf('JcRelativeRelationship', 'NULL_RELATIVE_RELATIONSHIP')]))]).

    
jmethod('JcBasicProjectileWeaponPart', s, jnew, [l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_weaponProperties, l_scoreableInterface, l_relativeRelationship],
    [ret(alloc('JcBasicProjectileWeaponPart', jinit_JcBasicProjectileWeaponPart, [l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_weaponProperties, l_scoreableInterface, l_relativeRelationship], false))]).

jmethod('JcBasicProjectileWeaponPart', i, jinit_JcBasicProjectileWeaponPart, [l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_weaponProperties, l_scoreableInterface, l_relativeRelationship],
    [nop,
        do(nv(this, 'JcBasicWeaponPart', jinit_JcBasicWeaponPart, [l_animationInterface, l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship])),
        set(fld(this, f_weaponLayerCircularStaticPool), l_weaponLayerCircularStaticPool)]).

    
jmethod('JcBasicProjectileWeaponPart', i, jm_processScore, [l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface],
    [nop,
        if(any([and(ne(l_allbinaryLayerManager, null), not(inst(l_allbinaryLayerManager, 'JcAllBinaryLayerManager'))), and(ne(l_weaponProperties, null), not(inst(l_weaponProperties, 'JcWeaponProperties')))]), [ret(sup(this, 'JcBasicWeaponPart', jm_processScore, [l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface]))], []),
        local(l_weaponLayer, send(fld(this, f_weaponLayerCircularStaticPool), jm_getInstanceWeaponLayer, [send(this, jm_getOwnerLayerInterface, []), send(fld(this, f_relativeRelationship), jm_getX, []), send(fld(this, f_relativeRelationship), jm_getY, []), send(fld(this, f_relativeRelationship), jm_getZ, []), conv(i, l_angle), conv(i, l_otherAngle), l_weaponProperties, l_scoreableInterface])),
        do(send(l_allbinaryLayerManager, jm_append, [l_weaponLayer]))]).

