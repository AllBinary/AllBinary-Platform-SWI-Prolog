% Generated Code Do Not Modify

jclass('JcInitEmulatorFactory', 'JObject', [], [f_initEmulator = false], ['instance' = null], 'org.allbinary.emulator', class).

jmethod('JcInitEmulatorFactory', s, jclinit, [],
    [nop,
        set(sf('JcInitEmulatorFactory', 'instance'), new('JcInitEmulatorFactory', []))]).

jmethod('JcInitEmulatorFactory', s, jnew, [],
    [ret(alloc('JcInitEmulatorFactory', jinit_JcInitEmulatorFactory, [], false))]).

jmethod('JcInitEmulatorFactory', i, jinit_JcInitEmulatorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_initEmulator), false)]).

    
jmethod('JcInitEmulatorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInitEmulatorFactory', 'instance'))]).

    
jmethod('JcInitEmulatorFactory', i, jm_setInitEmulator, [l_initEmulator],
    [nop,
        set(fld(this, f_initEmulator), l_initEmulator)]).

    
jmethod('JcInitEmulatorFactory', i, jm_isInitEmulator, [],
    [nop,
        ret(fld(this, f_initEmulator))]).

