% Generated Code Do Not Modify

jclass('JcSWTProcessorUtil', 'JObject', [], [f_swtProcessor = null], ['instance' = null], 'org.allbinary.emulator.swt', class).

jmethod('JcSWTProcessorUtil', s, jclinit, [],
    [nop,
        set(sf('JcSWTProcessorUtil', 'instance'), new('JcSWTProcessorUtil', []))]).

jmethod('JcSWTProcessorUtil', s, jnew, [],
    [ret(alloc('JcSWTProcessorUtil', jinit_JcSWTProcessorUtil, [], false))]).

jmethod('JcSWTProcessorUtil', i, jinit_JcSWTProcessorUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_swtProcessor), scall('JcSWTProcessor', jm_getInstance, []))]).

    
jmethod('JcSWTProcessorUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSWTProcessorUtil', 'instance'))]).

