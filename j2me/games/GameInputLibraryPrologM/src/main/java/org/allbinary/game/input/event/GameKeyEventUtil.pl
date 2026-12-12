% Generated Code Do Not Modify

jclass('JcGameKeyEventUtil', 'JObject', [], [], [], 'org.allbinary.game.input.event', class).

jmethod('JcGameKeyEventUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcGameKeyEventUtil', s, jnew, [],
    [ret(alloc('JcGameKeyEventUtil', jinit_JcGameKeyEventUtil, [], false))]).

jmethod('JcGameKeyEventUtil', i, jinit_JcGameKeyEventUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGameKeyEventUtil', s, jm_getKey, [l_anyType],
    [nop,
        local(l_gameKeyEvent, l_anyType),
        ret(send(l_gameKeyEvent, jm_getKey, []))]).

