% Generated Code Do Not Modify

jclass('JcKeyFactoryInitializer', 'JcInit', [], [f_logUtil = null], [], 'org.allbinary.game.input', class).

jmethod('JcKeyFactoryInitializer', s, jclinit, [],
    [nop,
        do(scall('JcInit', jclinit, []))]).

jmethod('JcKeyFactoryInitializer', s, jnew, [],
    [ret(alloc('JcKeyFactoryInitializer', jinit_JcKeyFactoryInitializer, [], false))]).

jmethod('JcKeyFactoryInitializer', i, jinit_JcKeyFactoryInitializer, [],
    [do(nv(this, 'JcInit', jinit_JcInit, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcKeyFactoryInitializer', i, jm_init, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_INIT)])),
        do(send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_initWithRange, [0x2D0, 6]))]).

