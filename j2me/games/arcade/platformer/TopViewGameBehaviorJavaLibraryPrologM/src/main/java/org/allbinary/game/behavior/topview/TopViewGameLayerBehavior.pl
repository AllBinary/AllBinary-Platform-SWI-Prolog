% Generated Code Do Not Modify

jclass('JcTopViewGameLayerBehavior', 'JcGameLayerBehavior', [], [f_maxGravityActionIndex = 0, f_isJumpAction = false, f_isJumpOver = false, f_isFallingWithoutJumpAttempt = false, f_gravityActionIndex = 0], [], 'org.allbinary.game.behavior.topview', class).

jmethod('JcTopViewGameLayerBehavior', s, jclinit, [],
    [nop,
        do(scall('JcGameLayerBehavior', jclinit, []))]).

    
jmethod('JcTopViewGameLayerBehavior', s, jnew, [l_maxGravityActionIndex],
    [ret(alloc('JcTopViewGameLayerBehavior', jinit_JcTopViewGameLayerBehavior, [l_maxGravityActionIndex], false))]).

jmethod('JcTopViewGameLayerBehavior', i, jinit_JcTopViewGameLayerBehavior, [l_maxGravityActionIndex],
    [nop,
        do(nv(this, 'JcGameLayerBehavior', jinit_JcGameLayerBehavior, [])),
        set(fld(this, f_isJumpAction), true),
        set(fld(this, f_isJumpOver), false),
        set(fld(this, f_isFallingWithoutJumpAttempt), false),
        set(fld(this, f_gravityActionIndex), 0),
        set(fld(this, f_maxGravityActionIndex), l_maxGravityActionIndex)]).

    
jmethod('JcTopViewGameLayerBehavior', i, jm_gravity, [],
    [nop,
        if(eq(fld(this, f_gravityActionIndex), 0), [
            do(pre(fld(this, f_gravityActionIndex), i, 1)),
            set(fld(this, f_isFallingWithoutJumpAttempt), true)], [])]).

    
jmethod('JcTopViewGameLayerBehavior', i, jm_land, [l_velocityProperties],
    [nop,
        do(send(send(l_velocityProperties, jm_getVelocityYBasicDecimalP, []), jm_setint, [0])),
        do(send(this, jm_landReset, []))]).

    
jmethod('JcTopViewGameLayerBehavior', i, jm_landReset, [],
    [nop,
        set(fld(this, f_gravityActionIndex), 0),
        set(fld(this, f_isFallingWithoutJumpAttempt), false),
        set(fld(this, f_isJumpAction), true),
        set(fld(this, f_isJumpOver), false)]).

    
jmethod('JcTopViewGameLayerBehavior', i, jm_up, [l_velocityProperties, l_acceleration, l_jumpBehavior, l_accelerationMultiplier],
    [nop,
        if(not(fld(this, f_isJumpOver)), [
            if(cmp(lt, fld(this, f_gravityActionIndex), fld(this, f_maxGravityActionIndex)), [
                local(l_acceleration2, bin(i, mul, neg(i, send(l_acceleration, jm_getForward, [])), l_accelerationMultiplier)),
                do(send(send(l_velocityProperties, jm_getVelocityYBasicDecimalP, []), jm_addint, [l_acceleration2])),
                do(send(l_velocityProperties, jm_limitXYToForwardAndReverseMaxVelocity, [])),
                do(pre(fld(this, f_gravityActionIndex), i, 1))], [])], []),
        if(fld(this, f_isJumpAction), [
            do(send(l_jumpBehavior, jm_process, [])),
            set(fld(this, f_isJumpAction), false)], [])]).

    
jmethod('JcTopViewGameLayerBehavior', i, jm_inputFrames, [l_velocityProperties],
    [nop,
        if(and(cmp(gt, fld(this, f_gravityActionIndex), 0), cmp(gt, send(send(l_velocityProperties, jm_getVelocityYBasicDecimalP, []), jm_getUnscaled, []), 0)), [
            set(fld(this, f_isJumpOver), true)], [])]).

