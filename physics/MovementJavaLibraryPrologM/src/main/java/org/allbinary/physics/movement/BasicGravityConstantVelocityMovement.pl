% Generated Code Do Not Modify

jclass('JcBasicGravityConstantVelocityMovement', 'JcBasicConstantVelocityMovement', [], [f_gravityUtil = null], [], 'org.allbinary.physics.movement', class).

jmethod('JcBasicGravityConstantVelocityMovement', s, jclinit, [],
    [nop,
        do(scall('JcBasicConstantVelocityMovement', jclinit, []))]).

    
jmethod('JcBasicGravityConstantVelocityMovement', s, jnew, [l_speedBasicDecimal],
    [ret(alloc('JcBasicGravityConstantVelocityMovement', jinit_JcBasicGravityConstantVelocityMovement, [l_speedBasicDecimal], false))]).

jmethod('JcBasicGravityConstantVelocityMovement', i, jinit_JcBasicGravityConstantVelocityMovement, [l_speedBasicDecimal],
    [nop,
        do(nv(this, 'JcBasicConstantVelocityMovement', jinit_JcBasicConstantVelocityMovement, [l_speedBasicDecimal, new('JcVelocityProperties', [conv(i, send(l_speedBasicDecimal, jm_getUnscaled, [])), conv(i, send(l_speedBasicDecimal, jm_getUnscaled, []))])])),
        set(fld(this, f_gravityUtil), scall('JcGravityUtil', jm_getInstance, []))]).

    
jmethod('JcBasicGravityConstantVelocityMovement', i, jm_process, [l_layer],
    [nop,
        if(any([and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryGameLayer')))]), [ret(sup(this, 'JcBasicConstantVelocityMovement', jm_process, [l_layer]))], []),
        do(sup(this, 'JcBasicConstantVelocityMovement', jm_process, [l_layer])),
        do(send(fld(this, f_gravityUtil), jm_process, [send(this, jm_getVelocityProperties, []), fld(fld(this, f_gravityUtil), f_GAME_GRAVITY_VELOCITY)]))]).

