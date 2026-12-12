% Generated Code Do Not Modify

jclass('JcDisplayChangeEvent', 'JcAllBinaryEventObject', [], [], [], 'org.allbinary.graphics.displayable.event', class).

jmethod('JcDisplayChangeEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcDisplayChangeEvent', s, jnew, [l_anyType],
    [ret(alloc('JcDisplayChangeEvent', jinit_JcDisplayChangeEvent, [l_anyType], false))]).

jmethod('JcDisplayChangeEvent', i, jinit_JcDisplayChangeEvent, [l_anyType],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType]))]).

