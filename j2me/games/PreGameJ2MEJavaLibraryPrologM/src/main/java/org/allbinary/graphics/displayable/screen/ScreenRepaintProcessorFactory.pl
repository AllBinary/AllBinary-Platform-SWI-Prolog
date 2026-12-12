% Generated Code Do Not Modify

jclass('JcScreenRepaintProcessorFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.displayable.screen', class).

jmethod('JcScreenRepaintProcessorFactory', s, jclinit, [],
    [nop,
        set(sf('JcScreenRepaintProcessorFactory', 'instance'), new('JcScreenRepaintProcessorFactory', []))]).

    
jmethod('JcScreenRepaintProcessorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcScreenRepaintProcessorFactory', 'instance'))]).

    
jmethod('JcScreenRepaintProcessorFactory', s, jnew, [],
    [ret(alloc('JcScreenRepaintProcessorFactory', jinit_JcScreenRepaintProcessorFactory, [], false))]).

jmethod('JcScreenRepaintProcessorFactory', i, jinit_JcScreenRepaintProcessorFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcScreenRepaintProcessorFactory', i, jm_create, [l_displayable],
    [nop,
        if(not(scall('JcJ2MEUtil', jm_isJ2ME, [])), [
            ret(new('JcScreenRepaintProcessor', [l_displayable]))], [
            ret(scall('JcProcessor', jm_getInstance, []))])]).

