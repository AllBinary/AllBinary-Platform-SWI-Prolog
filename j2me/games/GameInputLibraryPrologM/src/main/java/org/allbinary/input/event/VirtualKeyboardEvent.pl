% Generated Code Do Not Modify

jclass('JcVirtualKeyboardEvent', 'JcAllBinaryEventObject', [], [], [], 'org.allbinary.input.event', class).

jmethod('JcVirtualKeyboardEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcVirtualKeyboardEvent', s, jnew, [l_anyType],
    [ret(alloc('JcVirtualKeyboardEvent', jinit_JcVirtualKeyboardEvent, [l_anyType], false))]).

jmethod('JcVirtualKeyboardEvent', i, jinit_JcVirtualKeyboardEvent, [l_anyType],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType]))]).

