% Generated Code Do Not Modify

jclass('JcCustomGravityConstantVelocityMovement', 'JcBasicConstantVelocityMovement', [], [f_customGravity = 0, f_gravityUtil = null], [], 'org.allbinary.physics.movement', class).

jmethod('JcCustomGravityConstantVelocityMovement', s, jclinit, [],
    [nop,
        do(scall('JcBasicConstantVelocityMovement', jclinit, []))]).

    
jmethod('JcCustomGravityConstantVelocityMovement', s, jnew, [l_speedBasicDecimal, l_customGravity],
    [ret(alloc('JcCustomGravityConstantVelocityMovement', jinit_JcCustomGravityConstantVelocityMovement, [l_speedBasicDecimal, l_customGravity], false))]).

jmethod('JcCustomGravityConstantVelocityMovement', i, jinit_JcCustomGravityConstantVelocityMovement, [l_speedBasicDecimal, l_customGravity],
    [nop,
        do(nv(this, 'JcBasicConstantVelocityMovement', jinit_JcBasicConstantVelocityMovement, [l_speedBasicDecimal, new('JcVelocityProperties', [conv(i, send(l_speedBasicDecimal, jm_getUnscaled, [])), conv(i, send(l_speedBasicDecimal, jm_getUnscaled, []))])])),
        set(fld(this, f_gravityUtil), scall('JcGravityUtil', jm_getInstance, [])),
        set(fld(this, f_customGravity), l_customGravity)]).

    
jmethod('JcCustomGravityConstantVelocityMovement', i, jm_process, [l_layer],
    [nop,
        if(any([and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryGameLayer')))]), [ret(sup(this, 'JcBasicConstantVelocityMovement', jm_process, [l_layer]))], []),
        do(sup(this, 'JcBasicConstantVelocityMovement', jm_process, [l_layer])),
        do(send(fld(this, f_gravityUtil), jm_process, [send(this, jm_getVelocityProperties, []), fld(this, f_customGravity)])),
        local(l_velocityProperties, send(this, jm_getVelocityProperties, [])),
        do(send(l_velocityProperties, jm_limitMaxYForwardVelocity, []))]).

