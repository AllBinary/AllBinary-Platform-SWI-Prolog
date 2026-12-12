% Generated Code Do Not Modify

jclass('JcUpDownVectorAI', 'JcBasicAI', [], [f_velocityInterface = null, f_index = 0], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcUpDownVectorAI', s, jclinit, [],
    [nop,
        do(scall('JcBasicAI', jclinit, []))]).

    
jmethod('JcUpDownVectorAI', s, jnew, [l_ownerLayerInterface, l_gameInput],
    [ret(alloc('JcUpDownVectorAI', jinit_JcUpDownVectorAI, [l_ownerLayerInterface, l_gameInput], false))]).

jmethod('JcUpDownVectorAI', i, jinit_JcUpDownVectorAI, [l_ownerLayerInterface, l_gameInput],
    [nop,
        do(nv(this, 'JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_index), 0),
        local(l_velocityInterfaceCompositeInterface, send(this, jm_getOwnerLayerInterface, [])),
        set(fld(this, f_velocityInterface), send(l_velocityInterfaceCompositeInterface, jm_getVelocityProperties, [])),
        do(send(send(fld(this, f_velocityInterface), jm_getVelocityYBasicDecimalP, []), jm_setint, [0]))]).

    
jmethod('JcUpDownVectorAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        local(l_y, bin(i, mul, send(send(this, jm_getOwnerLayerInterface, []), jm_getHeight, []), 270)),
        if(cmp(lt, fld(this, f_index), 5), [
            local(l_basicDecimal, send(fld(this, f_velocityInterface), jm_getVelocityYBasicDecimalP, [])),
            do(send(l_basicDecimal, jm_setint, [0])),
            do(send(l_basicDecimal, jm_addint, [l_y])),
            do(pre(fld(this, f_index), i, 1))], [
            if(cmp(lt, fld(this, f_index), 10), [
            local(l_basicDecimal, send(fld(this, f_velocityInterface), jm_getVelocityYBasicDecimalP, [])),
            do(send(l_basicDecimal, jm_setint, [0])),
            do(send(l_basicDecimal, jm_subtractint, [l_y])),
            do(pre(fld(this, f_index), i, 1))], [
            set(fld(this, f_index), 0),
            do(send(this, jm_processAI, [l_allBinaryLayerManager]))])])]).

