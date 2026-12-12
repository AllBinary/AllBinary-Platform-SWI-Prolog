% Generated Code Do Not Modify

jclass('JcViewWrapper', 'JcBaseViewWrapper', [], [f_view = null], [], 'org.allbinary.android.view', class).

jmethod('JcViewWrapper', s, jclinit, [],
    [nop,
        do(scall('JcBaseViewWrapper', jclinit, []))]).

    
jmethod('JcViewWrapper', s, jnew, [l_view],
    [ret(alloc('JcViewWrapper', jinit_JcViewWrapper, [l_view], false))]).

jmethod('JcViewWrapper', i, jinit_JcViewWrapper, [l_view],
    [nop,
        do(nv(this, 'JcBaseViewWrapper', jinit_JcBaseViewWrapper, [])),
        set(fld(this, f_view), l_view)]).

    
jmethod('JcViewWrapper', i, jm_invalidate, [],
    [nop,
        do(send(fld(this, f_view), jm_invalidate, []))]).

    
jmethod('JcViewWrapper', i, jm_postInvalidate, [],
    [nop,
        do(send(fld(this, f_view), jm_postInvalidate, []))]).

