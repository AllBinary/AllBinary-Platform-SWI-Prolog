% Generated Code Do Not Modify

jclass('JcGameMode', 'JObject', [], [f_name = null], ['NONE' = null, 'SERVER' = null, 'CLIENT' = null], 'org.allbinary.game', class).

jmethod('JcGameMode', s, jclinit, [],
    [nop,
        set(sf('JcGameMode', 'NONE'), new('JcGameMode', [fld(scall('JcStringUtil', jm_getInstance, []), f_NULL_STRING)])),
        set(sf('JcGameMode', 'SERVER'), new('JcGameMode', ["Server"])),
        set(sf('JcGameMode', 'CLIENT'), new('JcGameMode', ["Client"]))]).

    
jmethod('JcGameMode', s, jnew, [l_name],
    [ret(alloc('JcGameMode', jinit_JcGameMode, [l_name], false))]).

jmethod('JcGameMode', i, jinit_JcGameMode, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        do(send(this, jm_setName, [l_name]))]).

    
jmethod('JcGameMode', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcGameMode', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcGameMode', i, jm_toString, [],
    [nop,
        ret(send(this, jm_getName, []))]).

