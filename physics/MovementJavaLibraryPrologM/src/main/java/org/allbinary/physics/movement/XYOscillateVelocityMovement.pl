% Generated Code Do Not Modify

jclass('JcXYOscillateVelocityMovement', 'JcBasicConstantVelocityMovement', [], [f_oscillateMin = 0, f_oscillateMax = 0, f_oscillate = 0, f_oscillatePositive = false], [], 'org.allbinary.physics.movement', class).

jmethod('JcXYOscillateVelocityMovement', s, jclinit, [],
    [nop,
        do(scall('JcBasicConstantVelocityMovement', jclinit, []))]).

    
jmethod('JcXYOscillateVelocityMovement', s, jnew, [l_speedBasicDecimal, l_oscillateMin, l_oscillateMax],
    [ret(alloc('JcXYOscillateVelocityMovement', jinit_JcXYOscillateVelocityMovement, [l_speedBasicDecimal, l_oscillateMin, l_oscillateMax], false))]).

jmethod('JcXYOscillateVelocityMovement', i, jinit_JcXYOscillateVelocityMovement, [l_speedBasicDecimal, l_oscillateMin, l_oscillateMax],
    [nop,
        do(nv(this, 'JcBasicConstantVelocityMovement', jinit_JcBasicConstantVelocityMovement, [l_speedBasicDecimal, new('JcVelocityProperties', [conv(i, send(l_speedBasicDecimal, jm_getUnscaled, [])), conv(i, send(l_speedBasicDecimal, jm_getUnscaled, []))])])),
        set(fld(this, f_oscillateMin), l_oscillateMin),
        set(fld(this, f_oscillateMax), l_oscillateMax)]).

    
jmethod('JcXYOscillateVelocityMovement', i, jm_process, [l_layer],
    [nop,
        if(any([and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryGameLayer')))]), [ret(sup(this, 'JcBasicConstantVelocityMovement', jm_process, [l_layer]))], []),
        do(sup(this, 'JcBasicConstantVelocityMovement', jm_process, [l_layer])),
        if(cmp(lt, fld(this, f_oscillate), fld(this, f_oscillateMin)), [
            set(fld(this, f_oscillatePositive), true),
            do(send(send(send(this, jm_getVelocityProperties, []), jm_getVelocityYBasicDecimalP, []), jm_addint, [3000]))], [
            if(cmp(gt, fld(this, f_oscillate), fld(this, f_oscillateMax)), [
            set(fld(this, f_oscillatePositive), false),
            do(send(send(send(this, jm_getVelocityProperties, []), jm_getVelocityYBasicDecimalP, []), jm_subtractint, [3000]))], [])]),
        if(fld(this, f_oscillatePositive), [
            do(pre(fld(this, f_oscillate), i, 1)),
            do(send(send(send(this, jm_getVelocityProperties, []), jm_getVelocityXBasicDecimalP, []), jm_addint, [5000]))], [
            do(pre(fld(this, f_oscillate), i, -1)),
            do(send(send(send(this, jm_getVelocityProperties, []), jm_getVelocityXBasicDecimalP, []), jm_subtractint, [5000]))])]).

