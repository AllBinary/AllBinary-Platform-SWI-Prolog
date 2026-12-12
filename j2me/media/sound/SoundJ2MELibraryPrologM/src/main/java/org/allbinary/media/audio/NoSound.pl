% Generated Code Do Not Modify

jclass('JcNoSound', 'JcSound', [], [], ['instance' = null], 'org.allbinary.media.audio', class).

jmethod('JcNoSound', s, jclinit, [],
    [nop,
        do(scall('JcSound', jclinit, [])),
        set(sf('JcNoSound', 'instance'), new('JcNoSound', []))]).

    
jmethod('JcNoSound', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNoSound', 'instance'))]).

    
jmethod('JcNoSound', s, jnew, [],
    [ret(alloc('JcNoSound', jinit_JcNoSound, [], false))]).

jmethod('JcNoSound', i, jinit_JcNoSound, [],
    [nop,
        do(nv(this, 'JcSound', jinit_JcSound, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        do(send(this, jm_setPlayerP, [sf('JcNoPlayer', 'NO_PLAYER')]))]).

