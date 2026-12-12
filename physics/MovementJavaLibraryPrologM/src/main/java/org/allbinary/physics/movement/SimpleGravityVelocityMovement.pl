% Generated Code Do Not Modify

jclass('JcSimpleGravityVelocityMovement', 'JcBasicConstantVelocityMovement', [], [f_gravityUtil = null], [], 'org.allbinary.physics.movement', class).

jmethod('JcSimpleGravityVelocityMovement', s, jclinit, [],
    [nop,
        do(scall('JcBasicConstantVelocityMovement', jclinit, []))]).

    
jmethod('JcSimpleGravityVelocityMovement', s, jnew, [l_speedBasicDecimal],
    [ret(alloc('JcSimpleGravityVelocityMovement', jinit_JcSimpleGravityVelocityMovement, [l_speedBasicDecimal], false))]).

jmethod('JcSimpleGravityVelocityMovement', i, jinit_JcSimpleGravityVelocityMovement, [l_speedBasicDecimal],
    [nop,
        do(nv(this, 'JcBasicConstantVelocityMovement', jinit_JcBasicConstantVelocityMovement, [l_speedBasicDecimal, new('JcVelocityProperties', [conv(i, send(l_speedBasicDecimal, jm_getUnscaled, [])), conv(i, send(l_speedBasicDecimal, jm_getUnscaled, []))])])),
        set(fld(this, f_gravityUtil), scall('JcGravityUtil', jm_getInstance, []))]).

    
jmethod('JcSimpleGravityVelocityMovement', i, jm_process, [l_layer],
    [nop,
        if(any([and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryGameLayer')))]), [ret(sup(this, 'JcBasicConstantVelocityMovement', jm_process, [l_layer]))], []),
        do(send(fld(this, f_gravityUtil), jm_process, [send(this, jm_getVelocityProperties, []), fld(fld(this, f_gravityUtil), f_GAME_GRAVITY_VELOCITY)])),
        do(sup(this, 'JcBasicConstantVelocityMovement', jm_process, [l_layer]))]).

