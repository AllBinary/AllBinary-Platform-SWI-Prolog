% Generated Code Do Not Modify

jclass('JcStraightMultiProjectileWeaponPart', 'JcBasicWeaponPart', [], [f_weaponLayerCircularStaticPool = null, f_total = 0, f_noDecimalTrigTable = null], [], 'org.allbinary.game.part.weapon', class).

jmethod('JcStraightMultiProjectileWeaponPart', s, jclinit, [],
    [nop,
        do(scall('JcBasicWeaponPart', jclinit, []))]).

    
jmethod('JcStraightMultiProjectileWeaponPart', s, jm_createStraightMultiProjectileWeaponPart, [l_animationInterface, l_weaponLayerCircularStaticPool],
    [nop,
        ret(new('JcStraightMultiProjectileWeaponPart', [l_animationInterface, sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER'), l_weaponLayerCircularStaticPool, 2, sf('JcWeaponProperties', 'NULL_WEAPON_PROPERTIES'), scall('JcNoScoreable', jm_getInstance, []), sf('JcRelativeRelationship', 'NULL_RELATIVE_RELATIONSHIP')]))]).

    
jmethod('JcStraightMultiProjectileWeaponPart', s, jnew, [l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_total, l_weaponProperties, l_scoreableInterface, l_relativeRelationship],
    [ret(alloc('JcStraightMultiProjectileWeaponPart', jinit_JcStraightMultiProjectileWeaponPart, [l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_total, l_weaponProperties, l_scoreableInterface, l_relativeRelationship], false))]).

jmethod('JcStraightMultiProjectileWeaponPart', i, jinit_JcStraightMultiProjectileWeaponPart, [l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_total, l_weaponProperties, l_scoreableInterface, l_relativeRelationship],
    [nop,
        do(nv(this, 'JcBasicWeaponPart', jinit_JcBasicWeaponPart, [l_animationInterface, l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship])),
        set(fld(this, f_noDecimalTrigTable), scall('JcNoDecimalTrigTable', jm_getInstance, [])),
        set(fld(this, f_total), l_total),
        set(fld(this, f_weaponLayerCircularStaticPool), l_weaponLayerCircularStaticPool)]).

    
jmethod('JcStraightMultiProjectileWeaponPart', i, jm_processScore, [l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface],
    [nop,
        if(any([and(ne(l_allbinaryLayerManager, null), not(inst(l_allbinaryLayerManager, 'JcAllBinaryLayerManager'))), and(ne(l_weaponProperties, null), not(inst(l_weaponProperties, 'JcWeaponProperties')))]), [ret(sup(this, 'JcBasicWeaponPart', jm_processScore, [l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface]))], []),
        local(l_sourceLayerInterface, send(this, jm_getOwnerLayerInterface, [])),
        local(l_reducedWidth, bin(i, div, bin(i, mul, send(l_sourceLayerInterface, jm_getWidth, []), 8), 10)),
        local(l_halfWidth, bin(i, shr, l_reducedWidth, 1)),
        local(l_x, send(fld(this, f_relativeRelationship), jm_getX, [])),
        local(l_y, send(fld(this, f_relativeRelationship), jm_getY, [])),
        local(l_sine, 0),
        local(l_beamX, 0),
        local(l_cosine, 0),
        local(l_beamY, 0),
        local(l_weaponLayer, null),
        local(l_increment, bin(i, div, l_reducedWidth, bin(i, sub, fld(this, f_total), 1))),
        local(l_next, neg(i, l_halfWidth)),
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_total)), [do(pre(l_index, i, 1))], [
            set(l_sine, bin(l, mul, conv(l, l_next), send(fld(this, f_noDecimalTrigTable), jm_sin, [conv(i, l_angle)]))),
            set(l_beamX, conv(i, bin(l, div, l_sine, conv(l, fld(fld(this, f_noDecimalTrigTable), f_SCALE))))),
            set(l_cosine, bin(l, mul, conv(l, l_next), send(fld(this, f_noDecimalTrigTable), jm_cos, [conv(i, l_angle)]))),
            set(l_beamY, neg(i, conv(i, bin(l, div, l_cosine, conv(l, fld(fld(this, f_noDecimalTrigTable), f_SCALE)))))),
            set(l_weaponLayer, send(fld(this, f_weaponLayerCircularStaticPool), jm_getInstanceWeaponLayer, [l_sourceLayerInterface, bin(i, add, l_x, l_beamX), bin(i, add, l_y, l_beamY), 0, conv(i, l_angle), conv(i, l_otherAngle), l_weaponProperties, l_scoreableInterface])),
            do(send(l_allbinaryLayerManager, jm_append, [l_weaponLayer])),
            set(l_next, bin(i, add, l_next, l_increment))])]).

