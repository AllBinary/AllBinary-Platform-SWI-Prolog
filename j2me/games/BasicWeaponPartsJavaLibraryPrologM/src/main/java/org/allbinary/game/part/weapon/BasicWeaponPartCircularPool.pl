% Generated Code Do Not Modify

jclass('JcBasicWeaponPartCircularPool', 'JObject', [], [f_basicWeaponPart = null], ['NULL_BASIC_WEAPON_PART_CIRCULAR_POOL' = null], 'org.allbinary.game.part.weapon', class).

jmethod('JcBasicWeaponPartCircularPool', s, jclinit, [],
    [nop,
        set(sf('JcBasicWeaponPartCircularPool', 'NULL_BASIC_WEAPON_PART_CIRCULAR_POOL'), new('JcBasicWeaponPartCircularPool', []))]).

jmethod('JcBasicWeaponPartCircularPool', s, jnew, [],
    [ret(alloc('JcBasicWeaponPartCircularPool', jinit_JcBasicWeaponPartCircularPool, [], false))]).

jmethod('JcBasicWeaponPartCircularPool', i, jinit_JcBasicWeaponPartCircularPool, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_basicWeaponPart), sf('JcBasicWeaponPart', 'NULL_BASIC_WEAPON_PART'))]).

    
jmethod('JcBasicWeaponPartCircularPool', i, jm_init, [l_basicWeaponPartFactoryInterface],
    [nop,
        set(fld(this, f_basicWeaponPart), send(l_basicWeaponPartFactoryInterface, jm_getInstance, []))]).

    
jmethod('JcBasicWeaponPartCircularPool', i, jm_getInstance, [l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship],
    [nop,
        do(send(fld(this, f_basicWeaponPart), jm_init, [l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship])),
        ret(fld(this, f_basicWeaponPart))]).

