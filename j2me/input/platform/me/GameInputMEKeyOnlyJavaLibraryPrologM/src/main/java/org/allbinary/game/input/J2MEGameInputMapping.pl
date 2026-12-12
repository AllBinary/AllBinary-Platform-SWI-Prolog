% Generated Code Do Not Modify

jclass('JcJ2MEGameInputMapping', 'JcPersistentInputMapping', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcJ2MEGameInputMapping', s, jclinit, [],
    [nop,
        do(scall('JcPersistentInputMapping', jclinit, []))]).

    
jmethod('JcJ2MEGameInputMapping', s, jnew, [],
    [ret(alloc('JcJ2MEGameInputMapping', jinit_JcJ2MEGameInputMapping, [], false))]).

jmethod('JcJ2MEGameInputMapping', i, jinit_JcJ2MEGameInputMapping, [],
    [nop,
        do(nv(this, 'JcPersistentInputMapping', jinit_JcPersistentInputMapping, [fld(scall('JcGamePersistanceStrings', jm_getInstance, []), f_SAVED_INPUT_CONFIGURATION_RECORD_ID)]))]).

    
jmethod('JcJ2MEGameInputMapping', i, jm_init, [l_abeClientInformation],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_INIT)])),
        do(send(scall('JcJ2MEKeyFactory', jm_getInstance, []), jm_init, [])),
        do(sup(this, 'JcPersistentInputMapping', jm_init, [l_abeClientInformation])),
        if(or(eq(send(this, jm_getTotalMapped, []), 0), send(this, jm_isDefaultNew, [])), [
            do(send(send(this, jm_getInputMapping, []), jm_addMapping, [send(this, jm_getDefault, [])])),
            do(send(this, jm_save, [l_abeClientInformation]))], [])]).

    
jmethod('JcJ2MEGameInputMapping', i, jm_isDelete, [l_input],
    [nop,
        if(any([and(ne(l_input, null), not(inst(l_input, 'JcInput')))]), [ret(sup(this, 'JcPersistentInputMapping', jm_isDelete, [l_input]))], []),
        if(eq(l_input, fld(scall('JcGameKeyFactory', jm_getInstance, []), f_GAME_D)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcJ2MEGameInputMapping', i, jm_isSystemInput, [l_input],
    [nop,
        if(any([and(ne(l_input, null), not(inst(l_input, 'JcInput')))]), [ret(sup(this, 'JcPersistentInputMapping', jm_isSystemInput, [l_input]))], []),
        ret(false)]).

