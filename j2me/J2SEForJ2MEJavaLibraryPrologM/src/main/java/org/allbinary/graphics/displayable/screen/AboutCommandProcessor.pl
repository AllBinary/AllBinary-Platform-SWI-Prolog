% Generated Code Do Not Modify

jclass('JcAboutCommandProcessor', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.displayable.screen', class).

jmethod('JcAboutCommandProcessor', s, jclinit, [],
    [nop,
        set(sf('JcAboutCommandProcessor', 'instance'), new('JcAboutCommandProcessor', []))]).

jmethod('JcAboutCommandProcessor', s, jnew, [],
    [ret(alloc('JcAboutCommandProcessor', jinit_JcAboutCommandProcessor, [], false))]).

jmethod('JcAboutCommandProcessor', i, jinit_JcAboutCommandProcessor, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAboutCommandProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAboutCommandProcessor', 'instance'))]).

    
jmethod('JcAboutCommandProcessor', i, jm_process, [l_midletCommandListener, l_command, l_canvas],
    [nop,
        do(send(l_midletCommandListener, jm_commandAction, [l_command, l_canvas]))]).

