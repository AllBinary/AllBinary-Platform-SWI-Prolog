% Generated Code Do Not Modify

jclass('JcArcedMultiBeamWeaponPart', 'JcBasicWeaponPart', [], [f_weaponLayerCircularStaticPool = null, f_total = 0, f_TOTAL_ANGLE = 0], [], 'org.allbinary.game.part.weapon', class).

jmethod('JcArcedMultiBeamWeaponPart', s, jclinit, [],
    [nop,
        do(scall('JcBasicWeaponPart', jclinit, []))]).

    
jmethod('JcArcedMultiBeamWeaponPart', s, jnew, [l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_total, l_weaponProperties, l_scoreableInterface, l_relativeRelationship],
    [ret(alloc('JcArcedMultiBeamWeaponPart', jinit_JcArcedMultiBeamWeaponPart, [l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_total, l_weaponProperties, l_scoreableInterface, l_relativeRelationship], false))]).

jmethod('JcArcedMultiBeamWeaponPart', i, jinit_JcArcedMultiBeamWeaponPart, [l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_total, l_weaponProperties, l_scoreableInterface, l_relativeRelationship],
    [nop,
        do(nv(this, 'JcBasicWeaponPart', jinit_JcBasicWeaponPart, [l_animationInterface, l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship])),
        set(fld(this, f_TOTAL_ANGLE), conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE))),
        set(fld(this, f_total), l_total),
        set(fld(this, f_weaponLayerCircularStaticPool), l_weaponLayerCircularStaticPool)]).

    
jmethod('JcArcedMultiBeamWeaponPart', i, jm_processScore, [l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface],
    [nop,
        if(any([and(ne(l_allbinaryLayerManager, null), not(inst(l_allbinaryLayerManager, 'JcAllBinaryLayerManager'))), and(ne(l_weaponProperties, null), not(inst(l_weaponProperties, 'JcWeaponProperties')))]), [ret(sup(this, 'JcBasicWeaponPart', jm_processScore, [l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface]))], []),
        local(l_increment, conv(s, bin(i, div, bin(i, sub, fld(this, f_total), 1), fld(this, f_TOTAL_ANGLE)))),
        local(l_minAngle, conv(s, bin(i, sub, conv(i, l_angle), bin(i, shr, bin(i, mul, conv(i, l_increment), fld(this, f_total)), 1)))),
        local(l_next, 0),
        local(l_weaponLayer, null),
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_total)), [do(pre(l_index, i, 1))], [
            set(l_weaponLayer, send(fld(this, f_weaponLayerCircularStaticPool), jm_getInstanceWeaponLayer, [send(this, jm_getOwnerLayerInterface, []), send(fld(this, f_relativeRelationship), jm_getX, []), send(fld(this, f_relativeRelationship), jm_getY, []), 0, bin(i, add, l_minAngle, l_increment), conv(i, l_otherAngle), l_weaponProperties, l_scoreableInterface])),
            do(send(l_allbinaryLayerManager, jm_append, [l_weaponLayer])),
            set(l_next, bin(i, add, l_next, conv(i, l_increment)))])]).

