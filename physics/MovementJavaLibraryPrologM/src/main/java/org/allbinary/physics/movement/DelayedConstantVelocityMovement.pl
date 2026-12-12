% Generated Code Do Not Modify

jclass('JcDelayedConstantVelocityMovement', 'JcBasicConstantVelocityMovement', [], [f_timeDelayHelper = null], [], 'org.allbinary.physics.movement', class).

jmethod('JcDelayedConstantVelocityMovement', s, jclinit, [],
    [nop,
        do(scall('JcBasicConstantVelocityMovement', jclinit, []))]).

    
jmethod('JcDelayedConstantVelocityMovement', s, jnew, [l_basicDecimal, l_velocityProperties],
    [ret(alloc('JcDelayedConstantVelocityMovement', jinit_JcDelayedConstantVelocityMovement, [l_basicDecimal, l_velocityProperties], false))]).

jmethod('JcDelayedConstantVelocityMovement', i, jinit_JcDelayedConstantVelocityMovement, [l_basicDecimal, l_velocityProperties],
    [nop,
        do(nv(this, 'JcBasicConstantVelocityMovement', jinit_JcBasicConstantVelocityMovement, [l_basicDecimal, l_velocityProperties])),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [60]))]).

    
jmethod('JcDelayedConstantVelocityMovement', i, jm_init, [l_speedBasicDecimal, l_angle, l_otherAngle],
    [nop,
        if(any([and(ne(l_speedBasicDecimal, null), not(inst(l_speedBasicDecimal, 'JcBasicDecimal')))]), [ret(sup(this, 'JcBasicConstantVelocityMovement', jm_init, [l_speedBasicDecimal, l_angle, l_otherAngle]))], [])]).

    
jmethod('JcDelayedConstantVelocityMovement', i, jm_process, [l_layer],
    [nop,
        if(any([and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryGameLayer')))]), [ret(sup(this, 'JcBasicConstantVelocityMovement', jm_process, [l_layer]))], []),
        if(send(fld(this, f_timeDelayHelper), jm_isTime, [fld(scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, []), f_startTime)]), [
            do(sup(this, 'JcBasicConstantVelocityMovement', jm_process, [l_layer]))], [])]).

