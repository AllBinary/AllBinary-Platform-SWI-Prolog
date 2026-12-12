% Generated Code Do Not Modify

jclass('JcBasicVelocityProperties', 'JObject', ['JcBasicVelocityInterface'], [f_logUtil = null, f_velocityXBasicDecimal = null, f_velocityYBasicDecimal = null, f_velocityZBasicDecimal = null, f_axisMathVectorUtil = null, f_directionUtil = null], [], 'org.allbinary.game.physics.velocity', class).

jmethod('JcBasicVelocityProperties', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicVelocityProperties', s, jnew, [],
    [ret(alloc('JcBasicVelocityProperties', jinit_JcBasicVelocityProperties, [], false))]).

jmethod('JcBasicVelocityProperties', i, jinit_JcBasicVelocityProperties, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_axisMathVectorUtil), scall('JcAxisMathVectorUtil', jm_getInstance, [])),
        set(fld(this, f_directionUtil), scall('JcDirectionUtil', jm_getInstance, [])),
        set(fld(this, f_velocityXBasicDecimal), new('JcBasicDecimal', [0])),
        set(fld(this, f_velocityYBasicDecimal), new('JcBasicDecimal', [0])),
        set(fld(this, f_velocityZBasicDecimal), new('JcBasicDecimal', [0]))]).

    
jmethod('JcBasicVelocityProperties', i, jm_zero, [],
    [nop,
        do(send(fld(this, f_velocityXBasicDecimal), jm_setint, [0])),
        do(send(fld(this, f_velocityYBasicDecimal), jm_setint, [0])),
        do(send(fld(this, f_velocityZBasicDecimal), jm_setint, [0]))]).

    
jmethod('JcBasicVelocityProperties', i, jm_getVelocityXBasicDecimalP, [],
    [nop,
        ret(fld(this, f_velocityXBasicDecimal))]).

    
jmethod('JcBasicVelocityProperties', i, jm_getVelocityYBasicDecimalP, [],
    [nop,
        ret(fld(this, f_velocityYBasicDecimal))]).

    
jmethod('JcBasicVelocityProperties', i, jm_getVelocityZBasicDecimalP, [],
    [nop,
        ret(fld(this, f_velocityZBasicDecimal))]).

    
jmethod('JcBasicVelocityProperties', i, jm_setVelocityWithBigDecimalAndDirection, [l_magnitudeBasicDecimal, l_direction, l_otherDirection],
    [nop,
        local(l_angle, send(fld(this, f_directionUtil), jm_getAngle, [l_direction])),
        local(l_otherAngle, send(fld(this, f_directionUtil), jm_getAngle, [l_otherDirection])),
        do(send(this, jm_setVelocityWithBigDecimal, [l_magnitudeBasicDecimal, l_angle, l_otherAngle]))]).

    
jmethod('JcBasicVelocityProperties', i, jm_setVelocityWithDirection, [l_magnitude, l_direction, l_otherDirection],
    [nop,
        local(l_angle, send(fld(this, f_directionUtil), jm_getAngle, [l_direction])),
        local(l_otherAngle, send(fld(this, f_directionUtil), jm_getAngle, [l_otherDirection])),
        do(send(this, jm_setVelocity, [l_magnitude, l_angle, l_otherAngle]))]).

    
jmethod('JcBasicVelocityProperties', i, jm_addVelocityWithBigDecimalAndDirection, [l_magnitudeBasicDecimal, l_direction, l_otherDirection],
    [nop,
        local(l_angle, send(fld(this, f_directionUtil), jm_getAngle, [l_direction])),
        local(l_otherAngle, send(fld(this, f_directionUtil), jm_getAngle, [l_otherDirection])),
        do(send(this, jm_addVelocityWithBigDecimal, [l_magnitudeBasicDecimal, l_angle, l_otherAngle]))]).

    
jmethod('JcBasicVelocityProperties', i, jm_addVelocityWithDirection, [l_magnitude, l_direction, l_otherDirection],
    [nop,
        local(l_angle, send(fld(this, f_directionUtil), jm_getAngle, [l_direction])),
        local(l_otherAngle, send(fld(this, f_directionUtil), jm_getAngle, [l_otherDirection])),
        do(send(this, jm_addVelocity, [l_magnitude, l_angle, l_otherAngle]))]).

    
jmethod('JcBasicVelocityProperties', i, jm_setVelocityWithBigDecimal, [l_magnitudeBasicDecimal, l_angle, l_otherAngle],
    [nop,
        local(l_magnitude, send(l_magnitudeBasicDecimal, jm_getUnscaled, [])),
        do(send(this, jm_setVelocity, [l_magnitude, l_angle, l_otherAngle]))]).

    
jmethod('JcBasicVelocityProperties', i, jm_addVelocityWithBigDecimal, [l_magnitudeBasicDecimal, l_angle, l_otherAngle],
    [nop,
        local(l_magnitude, send(l_magnitudeBasicDecimal, jm_getUnscaled, [])),
        do(send(this, jm_addVelocity, [l_magnitude, l_angle, l_otherAngle]))]).

    
jmethod('JcBasicVelocityProperties', i, jm_setVelocity, [l_magnitude, l_angle, l_otherAngle],
    [nop,
        do(send(this, jm_setVelocityi, [l_magnitude, conv(i, send(l_angle, jm_getValue, [])), conv(i, send(l_otherAngle, jm_getValue, []))]))]).

    
jmethod('JcBasicVelocityProperties', i, jm_addVelocity, [l_magnitude, l_angle, l_otherAngle],
    [nop,
        do(send(this, jm_addVelocityi, [l_magnitude, conv(i, send(l_angle, jm_getValue, [])), conv(i, send(l_otherAngle, jm_getValue, []))]))]).

    
jmethod('JcBasicVelocityProperties', i, jm_setVelocityi, [l_magnitude, l_angle, l_otherAngle],
    [nop,
        local(l_xVector, bin(l, div, send(fld(this, f_axisMathVectorUtil), jm_calculateX, [l_magnitude, l_angle]), conv(l, send(fld(this, f_velocityXBasicDecimal), jm_getScaledFactorValue, [])))),
        local(l_yVector, bin(l, div, send(fld(this, f_axisMathVectorUtil), jm_calculateY, [l_magnitude, l_angle]), conv(l, send(fld(this, f_velocityYBasicDecimal), jm_getScaledFactorValue, [])))),
        local(l_zVector, bin(l, div, send(fld(this, f_axisMathVectorUtil), jm_calculateZ, [l_magnitude, l_otherAngle]), conv(l, send(fld(this, f_velocityZBasicDecimal), jm_getScaledFactorValue, [])))),
        do(send(fld(this, f_velocityXBasicDecimal), jm_setlong, [l_xVector])),
        do(send(fld(this, f_velocityYBasicDecimal), jm_setlong, [l_yVector])),
        do(send(fld(this, f_velocityZBasicDecimal), jm_setlong, [l_zVector]))]).

    
jmethod('JcBasicVelocityProperties', i, jm_addVelocityi, [l_magnitude, l_angle, l_otherAngle],
    [nop,
        local(l_xVector, bin(l, div, send(fld(this, f_axisMathVectorUtil), jm_calculateX, [l_magnitude, l_angle]), conv(l, send(fld(this, f_velocityXBasicDecimal), jm_getScaledFactorValue, [])))),
        local(l_yVector, bin(l, div, send(fld(this, f_axisMathVectorUtil), jm_calculateY, [l_magnitude, l_angle]), conv(l, send(fld(this, f_velocityYBasicDecimal), jm_getScaledFactorValue, [])))),
        local(l_zVector, bin(l, div, send(fld(this, f_axisMathVectorUtil), jm_calculateZ, [l_magnitude, l_otherAngle]), conv(l, send(fld(this, f_velocityZBasicDecimal), jm_getScaledFactorValue, [])))),
        do(send(fld(this, f_velocityXBasicDecimal), jm_addlong, [l_xVector])),
        do(send(fld(this, f_velocityYBasicDecimal), jm_addlong, [l_yVector])),
        do(send(fld(this, f_velocityZBasicDecimal), jm_addlong, [l_zVector]))]).

    
jmethod('JcBasicVelocityProperties', i, jm_toString, [],
    [nop,
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_positionStrings, scall('JcPositionStrings', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        do(send(l_stringBuffer, jm_append, ["Velocity "])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_X_LABEL)])),
        do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [fld(this, f_velocityXBasicDecimal)])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_Y_LABEL)])),
        do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [fld(this, f_velocityYBasicDecimal)])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_Z_LABEL)])),
        do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [fld(this, f_velocityZBasicDecimal)])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

