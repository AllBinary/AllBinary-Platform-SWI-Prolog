% Generated Code Do Not Modify

jclass('JcDragVelocityBehavior', 'JcVelocityBehaviorBase', [], [], ['instance' = null], 'org.allbinary.game.physics.velocity', class).

jmethod('JcDragVelocityBehavior', s, jclinit, [],
    [nop,
        do(scall('JcVelocityBehaviorBase', jclinit, [])),
        set(sf('JcDragVelocityBehavior', 'instance'), new('JcDragVelocityBehavior', []))]).

jmethod('JcDragVelocityBehavior', s, jnew, [],
    [ret(alloc('JcDragVelocityBehavior', jinit_JcDragVelocityBehavior, [], false))]).

jmethod('JcDragVelocityBehavior', i, jinit_JcDragVelocityBehavior, [],
    [do(nv(this, 'JcVelocityBehaviorBase', jinit_JcVelocityBehaviorBase, []))]).

    
jmethod('JcDragVelocityBehavior', i, jm_reduce, [l_velocityProperties, l_nominator, l_denominator],
    [nop,
        if(any([and(ne(l_velocityProperties, null), not(inst(l_velocityProperties, 'JcBasicVelocityProperties')))]), [ret(sup(this, 'JcVelocityBehaviorBase', jm_reduce, [l_velocityProperties, l_nominator, l_denominator]))], []),
        if(ne(send(send(l_velocityProperties, jm_getVelocityXBasicDecimalP, []), jm_getUnscaled, []), 0), [
            local(l_basicDecimal, send(l_velocityProperties, jm_getVelocityXBasicDecimalP, [])),
            do(send(l_basicDecimal, jm_multiplyint, [l_nominator])),
            do(send(l_basicDecimal, jm_divideint, [l_denominator]))], []),
        if(ne(send(send(l_velocityProperties, jm_getVelocityYBasicDecimalP, []), jm_getUnscaled, []), 0), [
            local(l_basicDecimal, send(l_velocityProperties, jm_getVelocityYBasicDecimalP, [])),
            do(send(l_basicDecimal, jm_multiplyint, [l_nominator])),
            do(send(l_basicDecimal, jm_divideint, [l_denominator]))], [])]).

    
jmethod('JcDragVelocityBehavior', i, jm_reduceX, [l_velocityProperties, l_nominator, l_denominator],
    [nop,
        if(any([and(ne(l_velocityProperties, null), not(inst(l_velocityProperties, 'JcBasicVelocityProperties')))]), [ret(sup(this, 'JcVelocityBehaviorBase', jm_reduceX, [l_velocityProperties, l_nominator, l_denominator]))], []),
        local(l_basicDecimal, send(l_velocityProperties, jm_getVelocityXBasicDecimalP, [])),
        if(ne(send(l_basicDecimal, jm_getUnscaled, []), 0), [
            do(send(l_basicDecimal, jm_multiplyint, [l_nominator])),
            do(send(l_basicDecimal, jm_divideint, [l_denominator]))], [])]).

    
jmethod('JcDragVelocityBehavior', i, jm_reduceY, [l_velocityProperties, l_nominator, l_denominator],
    [nop,
        if(any([and(ne(l_velocityProperties, null), not(inst(l_velocityProperties, 'JcBasicVelocityProperties')))]), [ret(sup(this, 'JcVelocityBehaviorBase', jm_reduceY, [l_velocityProperties, l_nominator, l_denominator]))], []),
        if(ne(send(send(l_velocityProperties, jm_getVelocityYBasicDecimalP, []), jm_getUnscaled, []), 0), [
            local(l_basicDecimal, send(l_velocityProperties, jm_getVelocityYBasicDecimalP, [])),
            do(send(l_basicDecimal, jm_multiplyint, [l_nominator])),
            do(send(l_basicDecimal, jm_divideint, [l_denominator]))], [])]).

