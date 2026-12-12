% Generated Code Do Not Modify

jclass('JcSound', 'JObject', ['JcSoundInterface', 'JcRunnable'], [f_resource = null, f_player = null], [], 'org.allbinary.media.audio', class).

jmethod('JcSound', s, jclinit, [],
    [nop]).

    
jmethod('JcSound', s, jnew, [l_resource],
    [ret(alloc('JcSound', jinit_JcSound, [l_resource], false))]).

jmethod('JcSound', i, jinit_JcSound, [l_resource],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_player), sf('JcNoPlayer', 'NO_PLAYER')),
        set(fld(this, f_resource), l_resource)]).

    
jmethod('JcSound', i, jm_getResource, [],
    [nop,
        ret(fld(this, f_resource))]).

    
jmethod('JcSound', i, jm_getPlayerP, [],
    [nop,
        ret(fld(this, f_player))]).

    
jmethod('JcSound', i, jm_setPlayerP, [l_player],
    [nop,
        set(fld(this, f_player), l_player)]).

    
jmethod('JcSound', i, jm_init, [],
    [nop]).

    
jmethod('JcSound', i, jm_getDuration, [],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcSound', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_player), jm_start, []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN)]))])], none)]).

