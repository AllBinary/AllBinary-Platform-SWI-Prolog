% Generated Code Do Not Modify

jclass('JcBoundsChangeEvent', 'JcAllBinaryEventObject', [], [], [], 'org.allbinary.bounds.event', class).

jmethod('JcBoundsChangeEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcBoundsChangeEvent', s, jnew, [l_rectangle],
    [ret(alloc('JcBoundsChangeEvent', jinit_JcBoundsChangeEvent, [l_rectangle], false))]).

jmethod('JcBoundsChangeEvent', i, jinit_JcBoundsChangeEvent, [l_rectangle],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_rectangle]))]).

    
jmethod('JcBoundsChangeEvent', i, jm_getRectangle, [],
    [nop,
        ret(send(this, jm_getSource, []))]).

