% Generated Code Do Not Modify

jclass('JcNoBasicConstantVelocityMovement', 'JcBasicConstantVelocityMovement', [], [], [], 'org.allbinary.physics.movement', class).

jmethod('JcNoBasicConstantVelocityMovement', s, jclinit, [],
    [nop,
        do(scall('JcBasicConstantVelocityMovement', jclinit, []))]).

    
jmethod('JcNoBasicConstantVelocityMovement', s, jnew, [],
    [ret(alloc('JcNoBasicConstantVelocityMovement', jinit_JcNoBasicConstantVelocityMovement, [], false))]).

jmethod('JcNoBasicConstantVelocityMovement', i, jinit_JcNoBasicConstantVelocityMovement, [],
    [nop,
        do(nv(this, 'JcBasicConstantVelocityMovement', jinit_JcBasicConstantVelocityMovement, [sf('JcBasicDecimal', 'ZERO_BIGDECIMAL'), new('JcBasicVelocityProperties', [])]))]).

    
jmethod('JcNoBasicConstantVelocityMovement', i, jm_process, [l_layer],
    [nop,
        if(any([and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryGameLayer')))]), [ret(sup(this, 'JcBasicConstantVelocityMovement', jm_process, [l_layer]))], [])]).

