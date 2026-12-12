% Generated Code Do Not Modify

jclass('JcConstantVelocityNotifyViewChangeMovement', 'JcMovement', [], [f_basicVelocityProperties = null, f_speedBasicDecimal = null, f_axisMathVectorUtil = null], [], 'org.allbinary.physics.movement', class).

jmethod('JcConstantVelocityNotifyViewChangeMovement', s, jclinit, [],
    [nop,
        do(scall('JcMovement', jclinit, []))]).

    
jmethod('JcConstantVelocityNotifyViewChangeMovement', s, jnew, [],
    [ret(alloc('JcConstantVelocityNotifyViewChangeMovement', jinit_JcConstantVelocityNotifyViewChangeMovement, [], false))]).

jmethod('JcConstantVelocityNotifyViewChangeMovement', i, jinit_JcConstantVelocityNotifyViewChangeMovement, [],
    [nop,
        do(nv(this, 'JcMovement', jinit_JcMovement, [])),
        set(fld(this, f_axisMathVectorUtil), scall('JcAxisMathVectorUtil', jm_getInstance, [])),
        set(fld(this, f_speedBasicDecimal), sf('JcBasicDecimal', 'ZERO_BIGDECIMAL')),
        set(fld(this, f_basicVelocityProperties), new('JcBasicVelocityProperties', []))]).

    
jmethod('JcConstantVelocityNotifyViewChangeMovement', i, jm_init, [l_speedBasicDecimal, l_angle, l_otherAngle],
    [nop,
        if(any([and(ne(l_speedBasicDecimal, null), not(inst(l_speedBasicDecimal, 'JcBasicDecimal')))]), [ret(sup(this, 'JcMovement', jm_init, [l_speedBasicDecimal, l_angle, l_otherAngle]))], []),
        set(fld(this, f_speedBasicDecimal), l_speedBasicDecimal),
        local(l_angleFactory, scall('JcAngleFactory', jm_getInstance, [])),
        do(send(fld(this, f_basicVelocityProperties), jm_setVelocityWithBigDecimal, [l_speedBasicDecimal, send(l_angleFactory, jm_getAt, [l_angle]), send(l_angleFactory, jm_getAt, [l_otherAngle])]))]).

    
jmethod('JcConstantVelocityNotifyViewChangeMovement', i, jm_moveOutsideRadius, [l_layer, l_radius, l_angle, l_otherAngle],
    [nop,
        local(l_scaleFactorValue, send(fld(this, f_speedBasicDecimal), jm_getScaledFactorValue, [])),
        local(l_xVector, conv(i, bin(l, div, send(fld(this, f_axisMathVectorUtil), jm_calculateX, [l_radius, l_angle]), conv(l, l_scaleFactorValue)))),
        local(l_yVector, conv(i, bin(l, div, send(fld(this, f_axisMathVectorUtil), jm_calculateY, [l_radius, l_angle]), conv(l, l_scaleFactorValue)))),
        local(l_zVector, conv(i, bin(l, div, send(fld(this, f_axisMathVectorUtil), jm_calculateZ, [l_radius, l_otherAngle]), conv(l, l_scaleFactorValue)))),
        do(send(l_layer, jm_moveDXYZ, [l_xVector, l_yVector, l_zVector]))]).

    
jmethod('JcConstantVelocityNotifyViewChangeMovement', i, jm_process, [l_layer],
    [nop,
        if(any([and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryGameLayer')))]), [ret(sup(this, 'JcMovement', jm_process, [l_layer]))], []),
        local(l_x, send(send(fld(this, f_basicVelocityProperties), jm_getVelocityXBasicDecimalP, []), jm_getScaled, [])),
        local(l_y, send(send(fld(this, f_basicVelocityProperties), jm_getVelocityYBasicDecimalP, []), jm_getScaled, [])),
        local(l_z, send(send(fld(this, f_basicVelocityProperties), jm_getVelocityZBasicDecimalP, []), jm_getScaled, [])),
        do(send(l_layer, jm_moveDXYZ, [l_x, l_y, l_z])),
        if(or(or(ne(l_x, 0), ne(l_y, 0)), ne(l_z, 0)), [
            do(send(l_layer, jm_onViewPositionChangeEvent, []))], [])]).

    
jmethod('JcConstantVelocityNotifyViewChangeMovement', i, jm_stop, [],
    [nop,
        do(send(fld(this, f_basicVelocityProperties), jm_zero, []))]).

