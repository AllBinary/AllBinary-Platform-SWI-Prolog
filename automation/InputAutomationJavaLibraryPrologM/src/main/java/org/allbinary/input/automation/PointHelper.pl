% Generated Code Do Not Modify

jclass('JcPointHelper', 'JObject', [], [], ['two' = 0.0], 'org.allbinary.input.automation', class).

jmethod('JcPointHelper', s, jclinit, [],
    [nop,
        set(sf('JcPointHelper', 'two'), 2.0)]).

    
jmethod('JcPointHelper', s, jnew, [],
    [ret(alloc('JcPointHelper', jinit_JcPointHelper, [], false))]).

jmethod('JcPointHelper', i, jinit_JcPointHelper, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPointHelper', s, jm_getCenterPoint, [l_rectangle],
    [nop,
        local(l_x, bin(d, add, conv(d, send(l_rectangle, jm_getX, [])), bin(d, div, conv(d, send(l_rectangle, jm_getWidth, [])), sf('JcPointHelper', 'two')))),
        local(l_y, bin(d, add, conv(d, send(l_rectangle, jm_getY, [])), bin(d, div, conv(d, send(l_rectangle, jm_getHeight, [])), sf('JcPointHelper', 'two')))),
        ret(scall('JcPointFactory', jm_getInstance, [conv(i, l_x), conv(i, l_y)]))]).

