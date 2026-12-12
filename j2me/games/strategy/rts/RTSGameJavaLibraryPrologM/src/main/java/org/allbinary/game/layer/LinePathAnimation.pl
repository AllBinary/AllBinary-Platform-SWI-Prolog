% Generated Code Do Not Modify

jclass('JcLinePathAnimation', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.layer', class).

jmethod('JcLinePathAnimation', s, jclinit, [],
    [nop,
        set(sf('JcLinePathAnimation', 'instance'), new('JcLinePathAnimation', []))]).

jmethod('JcLinePathAnimation', s, jnew, [],
    [ret(alloc('JcLinePathAnimation', jinit_JcLinePathAnimation, [], false))]).

jmethod('JcLinePathAnimation', i, jinit_JcLinePathAnimation, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLinePathAnimation', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLinePathAnimation', 'instance'))]).

    
jmethod('JcLinePathAnimation', i, jm_paint, [l_graphics, l_point, l_nextPoint, l_tiledLayer],
    [nop,
        do(send(l_graphics, jm_drawLine, [send(l_nextPoint, jm_getX, []), send(l_nextPoint, jm_getY, []), send(l_point, jm_getX, []), send(l_point, jm_getY, [])]))]).

