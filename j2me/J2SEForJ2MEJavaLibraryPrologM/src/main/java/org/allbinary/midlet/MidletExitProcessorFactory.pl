% Generated Code Do Not Modify

jclass('JcMidletExitProcessorFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.midlet', class).

jmethod('JcMidletExitProcessorFactory', s, jclinit, [],
    [nop,
        set(sf('JcMidletExitProcessorFactory', 'instance'), new('JcMidletExitProcessorFactory', []))]).

jmethod('JcMidletExitProcessorFactory', s, jnew, [],
    [ret(alloc('JcMidletExitProcessorFactory', jinit_JcMidletExitProcessorFactory, [], false))]).

jmethod('JcMidletExitProcessorFactory', i, jinit_JcMidletExitProcessorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMidletExitProcessorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMidletExitProcessorFactory', 'instance'))]).

    
jmethod('JcMidletExitProcessorFactory', i, jm_getExitInstance, [l_midlet],
    [nop,
        if(or(scall('JcAppletUtil', jm_isAppletLoader, [l_midlet]), scall('JcJ2MEUtil', jm_isJ2ME, [])), [
            ret(scall('JcProcessor', jm_getInstance, []))], [
            ret(new('JcMidletExitProcessor', [l_midlet]))])]).

