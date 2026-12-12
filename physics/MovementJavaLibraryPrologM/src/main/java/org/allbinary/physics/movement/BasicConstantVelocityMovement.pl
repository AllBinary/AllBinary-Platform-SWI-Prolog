% Generated Code Do Not Modify

jclass('JcBasicConstantVelocityMovement', 'JcMovement', ['JcVelocityInterfaceCompositeInterface'], [f_velocityProperties = null, f_speedBasicDecimal = null, f_axisMathVectorUtil = null], [], 'org.allbinary.physics.movement', class).

jmethod('JcBasicConstantVelocityMovement', s, jclinit, [],
    [nop,
        do(scall('JcMovement', jclinit, []))]).

    
jmethod('JcBasicConstantVelocityMovement', s, jnew, [l_basicDecimal, l_velocityProperties],
    [ret(alloc('JcBasicConstantVelocityMovement', jinit_JcBasicConstantVelocityMovement, [l_basicDecimal, l_velocityProperties], false))]).

jmethod('JcBasicConstantVelocityMovement', i, jinit_JcBasicConstantVelocityMovement, [l_basicDecimal, l_velocityProperties],
    [nop,
        do(nv(this, 'JcMovement', jinit_JcMovement, [])),
        set(fld(this, f_speedBasicDecimal), sf('JcBasicDecimal', 'ZERO_BIGDECIMAL')),
        set(fld(this, f_axisMathVectorUtil), scall('JcAxisMathVectorUtil', jm_getInstance, [])),
        do(send(this, jm_setSpeedBasicDecimal, [l_basicDecimal])),
        set(fld(this, f_velocityProperties), l_velocityProperties)]).

    
jmethod('JcBasicConstantVelocityMovement', i, jm_init, [l_speedBasicDecimal, l_angle, l_otherAngle],
    [nop,
        if(any([and(ne(l_speedBasicDecimal, null), not(inst(l_speedBasicDecimal, 'JcBasicDecimal')))]), [ret(sup(this, 'JcMovement', jm_init, [l_speedBasicDecimal, l_angle, l_otherAngle]))], []),
        set(fld(this, f_speedBasicDecimal), l_speedBasicDecimal),
        local(l_angleFactory, scall('JcAngleFactory', jm_getInstance, [])),
        do(send(fld(this, f_velocityProperties), jm_setVelocityWithBigDecimal, [l_speedBasicDecimal, send(l_angleFactory, jm_getAt, [l_angle]), send(l_angleFactory, jm_getAt, [l_otherAngle])]))]).

    
jmethod('JcBasicConstantVelocityMovement', i, jm_moveOutsideRadius, [l_layer, l_radius, l_angle, l_otherAngle],
    [nop,
        local(l_scaleFactorValue, send(fld(this, f_speedBasicDecimal), jm_getScaledFactorValue, [])),
        local(l_xVector, conv(i, bin(l, div, send(fld(this, f_axisMathVectorUtil), jm_calculateX, [l_radius, l_angle]), conv(l, l_scaleFactorValue)))),
        local(l_yVector, conv(i, bin(l, div, send(fld(this, f_axisMathVectorUtil), jm_calculateY, [l_radius, l_angle]), conv(l, l_scaleFactorValue)))),
        local(l_zVector, conv(i, bin(l, div, send(fld(this, f_axisMathVectorUtil), jm_calculateZ, [l_radius, l_otherAngle]), conv(l, l_scaleFactorValue)))),
        do(send(l_layer, jm_moveDXYZ, [l_xVector, l_yVector, l_zVector]))]).

    
jmethod('JcBasicConstantVelocityMovement', i, jm_process, [l_layer],
    [nop,
        if(any([and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryGameLayer')))]), [ret(sup(this, 'JcMovement', jm_process, [l_layer]))], []),
        do(send(l_layer, jm_moveDXYZ, [send(send(fld(this, f_velocityProperties), jm_getVelocityXBasicDecimalP, []), jm_getScaled, []), send(send(fld(this, f_velocityProperties), jm_getVelocityYBasicDecimalP, []), jm_getScaled, []), send(send(fld(this, f_velocityProperties), jm_getVelocityZBasicDecimalP, []), jm_getScaled, [])]))]).

    
jmethod('JcBasicConstantVelocityMovement', i, jm_toString, [],
    [nop,
        ret(send(fld(this, f_velocityProperties), jm_toString, []))]).

    
jmethod('JcBasicConstantVelocityMovement', i, jm_stop, [],
    [nop,
        do(send(fld(this, f_velocityProperties), jm_zero, []))]).

    
jmethod('JcBasicConstantVelocityMovement', i, jm_getVelocityProperties, [],
    [nop,
        ret(fld(this, f_velocityProperties))]).

    
jmethod('JcBasicConstantVelocityMovement', i, jm_setVelocityProperties, [l_velocityProperties],
    [nop,
        set(fld(this, f_velocityProperties), l_velocityProperties)]).

    
jmethod('JcBasicConstantVelocityMovement', i, jm_setSpeedBasicDecimal, [l_speedBasicDecimal],
    [nop,
        set(fld(this, f_speedBasicDecimal), l_speedBasicDecimal)]).

    
jmethod('JcBasicConstantVelocityMovement', i, jm_getSpeedBasicDecimal, [],
    [nop,
        ret(fld(this, f_speedBasicDecimal))]).

