% Generated Code Do Not Modify

jclass('JcPCGameInputMapping', 'JcPersistentInputMapping', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcPCGameInputMapping', s, jclinit, [],
    [nop,
        do(scall('JcPersistentInputMapping', jclinit, []))]).

    
jmethod('JcPCGameInputMapping', s, jnew, [],
    [ret(alloc('JcPCGameInputMapping', jinit_JcPCGameInputMapping, [], false))]).

jmethod('JcPCGameInputMapping', i, jinit_JcPCGameInputMapping, [],
    [nop,
        do(nv(this, 'JcPersistentInputMapping', jinit_JcPersistentInputMapping, [fld(scall('JcGamePersistanceStrings', jm_getInstance, []), f_SAVED_INPUT_CONFIGURATION_RECORD_ID)]))]).

    
jmethod('JcPCGameInputMapping', i, jm_init, [l_abeClientInformation],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_INIT)])),
        do(scall('JcPCKeyFactory', jm_getInstance, [])),
        do(scall('JcTouchMotionGestureFactory', jm_getInstance, [])),
        do(scall('JcTrackballMotionGestureFactory', jm_getInstance, [])),
        do(scall('JcBasicTouchInputFactory', jm_getInstance, [])),
        do(sup(this, 'JcPersistentInputMapping', jm_init, [l_abeClientInformation])),
        if(or(eq(send(this, jm_getTotalMapped, []), 0), send(this, jm_isDefaultNew, [])), [
            do(send(send(this, jm_getInputMapping, []), jm_addMapping, [send(this, jm_getDefault, [])])),
            do(send(this, jm_save, [l_abeClientInformation]))], [])]).

    
jmethod('JcPCGameInputMapping', i, jm_isDelete, [l_input],
    [nop,
        if(any([and(ne(l_input, null), not(inst(l_input, 'JcInput')))]), [ret(sup(this, 'JcPersistentInputMapping', jm_isDelete, [l_input]))], []),
        if(eq(l_input, fld(scall('JcPCKeyFactory', jm_getInstance, []), f_DEL)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcPCGameInputMapping', i, jm_isSystemInput, [l_input],
    [nop,
        if(any([and(ne(l_input, null), not(inst(l_input, 'JcInput')))]), [ret(sup(this, 'JcPersistentInputMapping', jm_isSystemInput, [l_input]))], []),
        ret(false)]).

