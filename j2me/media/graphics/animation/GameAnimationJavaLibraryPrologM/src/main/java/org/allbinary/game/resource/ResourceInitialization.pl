% Generated Code Do Not Modify

jclass('JcResourceInitialization', 'JcInit', [], [], [], 'org.allbinary.game.resource', class).

jmethod('JcResourceInitialization', s, jclinit, [],
    [nop,
        do(scall('JcInit', jclinit, []))]).

jmethod('JcResourceInitialization', s, jnew, [],
    [ret(alloc('JcResourceInitialization', jinit_JcResourceInitialization, [], false))]).

jmethod('JcResourceInitialization', i, jinit_JcResourceInitialization, [],
    [do(nv(this, 'JcInit', jinit_JcInit, []))]).

