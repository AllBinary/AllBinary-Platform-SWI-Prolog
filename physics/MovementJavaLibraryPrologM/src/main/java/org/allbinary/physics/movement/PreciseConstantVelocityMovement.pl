% Generated Code Do Not Modify

jclass('JcPreciseConstantVelocityMovement', 'JcBasicConstantVelocityMovement', [], [f_accumulatedX = 0, f_accumulatedY = 0, f_accumulatedZ = 0, f_factorValue = 0], [], 'org.allbinary.physics.movement', class).

jmethod('JcPreciseConstantVelocityMovement', s, jclinit, [],
    [nop,
        do(scall('JcBasicConstantVelocityMovement', jclinit, []))]).

    
jmethod('JcPreciseConstantVelocityMovement', s, jnew, [l_basicDecimal, l_velocityProperties],
    [ret(alloc('JcPreciseConstantVelocityMovement', jinit_JcPreciseConstantVelocityMovement, [l_basicDecimal, l_velocityProperties], false))]).

jmethod('JcPreciseConstantVelocityMovement', i, jinit_JcPreciseConstantVelocityMovement, [l_basicDecimal, l_velocityProperties],
    [nop,
        do(nv(this, 'JcBasicConstantVelocityMovement', jinit_JcBasicConstantVelocityMovement, [l_basicDecimal, l_velocityProperties])),
        set(fld(this, f_factorValue), fld(scall('JcScaleFactorFactory', jm_getInstance, []), f_DEFAULT_SCALE_VALUE))]).

    
jmethod('JcPreciseConstantVelocityMovement', i, jm_init, [l_speedBasicDecimal, l_angle, l_otherAngle],
    [nop,
        if(any([and(ne(l_speedBasicDecimal, null), not(inst(l_speedBasicDecimal, 'JcBasicDecimal')))]), [ret(sup(this, 'JcBasicConstantVelocityMovement', jm_init, [l_speedBasicDecimal, l_angle, l_otherAngle]))], [])]).

    
jmethod('JcPreciseConstantVelocityMovement', i, jm_process, [l_layer],
    [nop,
        if(any([and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryGameLayer')))]), [ret(sup(this, 'JcBasicConstantVelocityMovement', jm_process, [l_layer]))], []),
        local(l_mathUtil, scall('JcMathUtil', jm_getInstance, [])),
        local(l_velocityProperties, send(this, jm_getVelocityProperties, [])),
        set(fld(this, f_accumulatedX), conv(i, bin(l, add, conv(l, fld(this, f_accumulatedX)), send(send(l_velocityProperties, jm_getVelocityXBasicDecimalP, []), jm_getUnscaled, [])))),
        set(fld(this, f_accumulatedY), conv(i, bin(l, add, conv(l, fld(this, f_accumulatedY)), send(send(l_velocityProperties, jm_getVelocityYBasicDecimalP, []), jm_getUnscaled, [])))),
        set(fld(this, f_accumulatedZ), conv(i, bin(l, add, conv(l, fld(this, f_accumulatedZ)), send(send(l_velocityProperties, jm_getVelocityZBasicDecimalP, []), jm_getUnscaled, [])))),
        do(send(l_layer, jm_moveDXYZ, [bin(i, div, fld(this, f_accumulatedX), fld(this, f_factorValue)), bin(i, div, fld(this, f_accumulatedY), fld(this, f_factorValue)), bin(i, div, fld(this, f_accumulatedZ), fld(this, f_factorValue))])),
        if(cmp(gt, send(l_mathUtil, jm_abs, [fld(this, f_accumulatedX)]), fld(this, f_factorValue)), [
            set(fld(this, f_accumulatedX), 0)], []),
        if(cmp(gt, send(l_mathUtil, jm_abs, [fld(this, f_accumulatedY)]), fld(this, f_factorValue)), [
            set(fld(this, f_accumulatedY), 0)], []),
        if(cmp(gt, send(l_mathUtil, jm_abs, [fld(this, f_accumulatedZ)]), fld(this, f_factorValue)), [
            set(fld(this, f_accumulatedZ), 0)], [])]).

