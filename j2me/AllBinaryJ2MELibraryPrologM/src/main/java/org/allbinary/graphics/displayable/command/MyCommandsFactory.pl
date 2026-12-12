% Generated Code Do Not Modify

jclass('JcMyCommandsFactory', 'JObject', [], [f_NO_COMMAND = null, f_GAUGE_CHANGE = null, f_SET_DISPLAYABLE = null, f_PAUSE_COMMAND = null, f_RESUME_COMMAND = null], ['instance' = null], 'org.allbinary.graphics.displayable.command', class).

jmethod('JcMyCommandsFactory', s, jclinit, [],
    [nop,
        set(sf('JcMyCommandsFactory', 'instance'), new('JcMyCommandsFactory', []))]).

    
jmethod('JcMyCommandsFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMyCommandsFactory', 'instance'))]).

    
jmethod('JcMyCommandsFactory', s, jnew, [],
    [ret(alloc('JcMyCommandsFactory', jinit_JcMyCommandsFactory, [], false))]).

jmethod('JcMyCommandsFactory', i, jinit_JcMyCommandsFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NO_COMMAND), new('JcCommand', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), neg(i, 1), neg(i, 1)])),
        set(fld(this, f_GAUGE_CHANGE), new('JcCommand', ["GAUGE_CHANGE", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'ITEM'), 1])),
        set(fld(this, f_SET_DISPLAYABLE), new('JcCommand', ["Display", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 2])),
        set(fld(this, f_PAUSE_COMMAND), new('JcCommand', ["Pause", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 0])),
        set(fld(this, f_RESUME_COMMAND), new('JcCommand', ["Resume", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 0]))]).

