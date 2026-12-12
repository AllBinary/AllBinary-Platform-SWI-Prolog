% Generated Code Do Not Modify

jclass('JcWeaponLayerCircularPool', 'JcAllBinaryLayerCircularPool', [], [], [], 'org.allbinary.game.layer.weapon', class).

jmethod('JcWeaponLayerCircularPool', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryLayerCircularPool', jclinit, []))]).

    
jmethod('JcWeaponLayerCircularPool', s, jnew, [],
    [ret(alloc('JcWeaponLayerCircularPool', jinit_JcWeaponLayerCircularPool, [], false))]).

jmethod('JcWeaponLayerCircularPool', i, jinit_JcWeaponLayerCircularPool, [],
    [nop,
        do(nv(this, 'JcAllBinaryLayerCircularPool', jinit_JcAllBinaryLayerCircularPool, []))]).

    
jmethod('JcWeaponLayerCircularPool', i, jm_getInstanceWeaponLayer, [l_sourceLayerInterface, l_x, l_y, l_z, l_angle, l_otherAngle, l_weaponProperties, l_scoreable],
    [nop,
        local(l_weaponLayer, sup(this, 'JcAllBinaryLayerCircularPool', jm_getNextInstance, [])),
        do(send(l_weaponLayer, jm_initXYZ, [l_x, l_y, l_z])),
        do(send(l_weaponLayer, jm_init, [l_sourceLayerInterface, l_angle, l_otherAngle, l_weaponProperties, l_scoreable])),
        ret(l_weaponLayer)]).

