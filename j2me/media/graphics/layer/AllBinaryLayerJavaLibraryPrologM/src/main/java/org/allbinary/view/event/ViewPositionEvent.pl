% Generated Code Do Not Modify

jclass('JcViewPositionEvent', 'JcAllBinaryEventObject', [], [], [], 'org.allbinary.view.event', class).

jmethod('JcViewPositionEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcViewPositionEvent', s, jnew, [l_anyType],
    [ret(alloc('JcViewPositionEvent', jinit_JcViewPositionEvent, [l_anyType], false))]).

jmethod('JcViewPositionEvent', i, jinit_JcViewPositionEvent, [l_anyType],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType]))]).

