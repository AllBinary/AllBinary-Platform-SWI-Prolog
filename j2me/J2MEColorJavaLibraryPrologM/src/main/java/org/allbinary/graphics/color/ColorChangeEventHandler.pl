% Generated Code Do Not Modify

jclass('JcColorChangeEventHandler', 'JcBasicEventHandler', [], [], ['eventHandler' = null], 'org.allbinary.graphics.color', class).

jmethod('JcColorChangeEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcColorChangeEventHandler', 'eventHandler'), new('JcColorChangeEventHandler', []))]).

    
jmethod('JcColorChangeEventHandler', s, jnew, [],
    [ret(alloc('JcColorChangeEventHandler', jinit_JcColorChangeEventHandler, [], false))]).

jmethod('JcColorChangeEventHandler', i, jinit_JcColorChangeEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcColorChangeEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcColorChangeEventHandler', 'eventHandler'))]).

