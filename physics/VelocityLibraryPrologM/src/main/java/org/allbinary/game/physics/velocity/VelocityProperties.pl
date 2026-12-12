% Generated Code Do Not Modify

jclass('JcVelocityProperties', 'JcBasicVelocityProperties', ['JcVelocityInterface'], [f_maxForwardVelocity = 0, f_maxReverseVelocity = 0], ['NULL_VELOCITY_PROPERTIES' = null], 'org.allbinary.game.physics.velocity', class).

jmethod('JcVelocityProperties', s, jclinit, [],
    [nop,
        do(scall('JcBasicVelocityProperties', jclinit, [])),
        set(sf('JcVelocityProperties', 'NULL_VELOCITY_PROPERTIES'), new('JcVelocityProperties', [0, 0]))]).

    
jmethod('JcVelocityProperties', s, jnew, [l_maxForwardVelocity, l_maxReverseVelocity],
    [ret(alloc('JcVelocityProperties', jinit_JcVelocityProperties, [l_maxForwardVelocity, l_maxReverseVelocity], false))]).

jmethod('JcVelocityProperties', i, jinit_JcVelocityProperties, [l_maxForwardVelocity, l_maxReverseVelocity],
    [nop,
        do(nv(this, 'JcBasicVelocityProperties', jinit_JcBasicVelocityProperties, [])),
        do(send(this, jm_setMaxForwardVelocity, [l_maxForwardVelocity])),
        do(send(this, jm_setMaxReverseVelocity, [l_maxReverseVelocity]))]).

    
jmethod('JcVelocityProperties', i, jm_getMaxForwardVelocity, [],
    [nop,
        ret(fld(this, f_maxForwardVelocity))]).

    
jmethod('JcVelocityProperties', i, jm_setMaxForwardVelocity, [l_maxForwardVelocity],
    [nop,
        set(fld(this, f_maxForwardVelocity), l_maxForwardVelocity)]).

    
jmethod('JcVelocityProperties', i, jm_getMaxReverseVelocity, [],
    [nop,
        ret(fld(this, f_maxReverseVelocity))]).

    
jmethod('JcVelocityProperties', i, jm_setMaxReverseVelocity, [l_maxReverseVelocity],
    [nop,
        set(fld(this, f_maxReverseVelocity), l_maxReverseVelocity)]).

    
jmethod('JcVelocityProperties', i, jm_limitMaxXYForwardVelocity, [],
    [nop,
        do(send(this, jm_limitMaxXYVelocity, [send(this, jm_getMaxForwardVelocity, [])]))]).

    
jmethod('JcVelocityProperties', i, jm_limitMaxXYReverseVelocity, [],
    [nop,
        do(send(this, jm_limitMaxXYVelocity, [send(this, jm_getMaxReverseVelocity, [])]))]).

    
jmethod('JcVelocityProperties', i, jm_limitMaxYForwardVelocity, [],
    [nop,
        do(send(this, jm_limitMaxYVelocity, [send(this, jm_getMaxForwardVelocity, [])]))]).

    
jmethod('JcVelocityProperties', i, jm_limitMaxYReverseVelocity, [],
    [nop,
        do(send(this, jm_limitMaxYVelocity, [send(this, jm_getMaxReverseVelocity, [])]))]).

    
jmethod('JcVelocityProperties', i, jm_limitMaxXForwardVelocity, [],
    [nop,
        do(send(this, jm_limitMaxXVelocity, [send(this, jm_getMaxForwardVelocity, [])]))]).

    
jmethod('JcVelocityProperties', i, jm_limitMaxXReverseVelocity, [],
    [nop,
        do(send(this, jm_limitMaxXVelocity, [send(this, jm_getMaxReverseVelocity, [])]))]).

    
jmethod('JcVelocityProperties', i, jm_isOverXYMaxForwardVelocity, [],
    [nop,
        ret(send(this, jm_isOverXYMaxVelocity, [send(this, jm_getMaxForwardVelocity, [])]))]).

    
jmethod('JcVelocityProperties', i, jm_isOverXYMaxReverseVelocity, [],
    [nop,
        ret(send(this, jm_isOverXYMaxVelocity, [send(this, jm_getMaxReverseVelocity, [])]))]).

    
jmethod('JcVelocityProperties', i, jm_limitXYToForwardAndReverseMaxVelocity, [],
    [nop,
        do(send(this, jm_limitMaxXYForwardVelocity, [])),
        do(send(this, jm_limitMaxXYReverseVelocity, []))]).

    
jmethod('JcVelocityProperties', i, jm_limitMaxXYVelocity, [l_maxVelocity],
    [nop,
        do(send(this, jm_limitMaxXVelocity, [l_maxVelocity])),
        do(send(this, jm_limitMaxYVelocity, [l_maxVelocity]))]).

    
jmethod('JcVelocityProperties', i, jm_limitMaxPositiveYVelocity, [l_maxVelocity],
    [nop,
        if(cmp(gt, send(fld(this, f_velocityYBasicDecimal), jm_getUnscaled, []), conv(l, l_maxVelocity)), [
            do(send(fld(this, f_velocityYBasicDecimal), jm_setint, [l_maxVelocity]))], [])]).

    
jmethod('JcVelocityProperties', i, jm_limitMaxNegativeYVelocity, [l_maxVelocity],
    [nop,
        if(cmp(lt, send(fld(this, f_velocityYBasicDecimal), jm_getUnscaled, []), conv(l, neg(i, l_maxVelocity))), [
            do(send(fld(this, f_velocityYBasicDecimal), jm_setint, [neg(i, l_maxVelocity)]))], [])]).

    
jmethod('JcVelocityProperties', i, jm_limitMaxYVelocity, [l_maxVelocity],
    [nop,
        do(send(this, jm_limitMaxPositiveYVelocity, [l_maxVelocity])),
        do(send(this, jm_limitMaxNegativeYVelocity, [l_maxVelocity]))]).

    
jmethod('JcVelocityProperties', i, jm_limitMaxXVelocity, [l_maxVelocity],
    [nop,
        if(cmp(gt, send(fld(this, f_velocityXBasicDecimal), jm_getUnscaled, []), conv(l, l_maxVelocity)), [
            do(send(fld(this, f_velocityXBasicDecimal), jm_setint, [l_maxVelocity]))], []),
        if(cmp(lt, send(fld(this, f_velocityXBasicDecimal), jm_getUnscaled, []), conv(l, neg(i, l_maxVelocity))), [
            do(send(fld(this, f_velocityXBasicDecimal), jm_setint, [neg(i, l_maxVelocity)]))], [])]).

    
jmethod('JcVelocityProperties', i, jm_isOverXYMaxVelocity, [l_maxVelocity],
    [nop,
        if(cmp(gt, send(fld(this, f_velocityXBasicDecimal), jm_getUnscaled, []), conv(l, l_maxVelocity)), [
            ret(true)], []),
        if(cmp(lt, send(fld(this, f_velocityXBasicDecimal), jm_getUnscaled, []), conv(l, neg(i, l_maxVelocity))), [
            ret(true)], []),
        if(cmp(gt, send(fld(this, f_velocityYBasicDecimal), jm_getUnscaled, []), conv(l, l_maxVelocity)), [
            ret(true)], []),
        if(cmp(lt, send(fld(this, f_velocityYBasicDecimal), jm_getUnscaled, []), conv(l, neg(i, l_maxVelocity))), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcVelocityProperties', i, jm_setVelocityi, [l_magnitude, l_angle, l_otherAngle],
    [nop,
        do(sup(this, 'JcBasicVelocityProperties', jm_setVelocityi, [l_magnitude, l_angle, l_otherAngle])),
        do(send(this, jm_limitXYToForwardAndReverseMaxVelocity, []))]).

    
jmethod('JcVelocityProperties', i, jm_addVelocityi, [l_magnitude, l_angle, l_otherAngle],
    [nop,
        do(sup(this, 'JcBasicVelocityProperties', jm_addVelocityi, [l_magnitude, l_angle, l_otherAngle])),
        do(send(this, jm_limitXYToForwardAndReverseMaxVelocity, []))]).

