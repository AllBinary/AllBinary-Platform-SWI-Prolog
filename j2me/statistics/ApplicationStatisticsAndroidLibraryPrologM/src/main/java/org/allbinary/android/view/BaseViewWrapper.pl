% Generated Code Do Not Modify

jclass('JcBaseViewWrapper', 'JObject', [], [], ['NULL_VIEW_WRAPPER' = null], 'org.allbinary.android.view', class).

jmethod('JcBaseViewWrapper', s, jclinit, [],
    [nop,
        set(sf('JcBaseViewWrapper', 'NULL_VIEW_WRAPPER'), new('JcBaseViewWrapper', []))]).

jmethod('JcBaseViewWrapper', s, jnew, [],
    [ret(alloc('JcBaseViewWrapper', jinit_JcBaseViewWrapper, [], false))]).

jmethod('JcBaseViewWrapper', i, jinit_JcBaseViewWrapper, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBaseViewWrapper', i, jm_invalidate, [],
    [nop]).

    
jmethod('JcBaseViewWrapper', i, jm_postInvalidate, [],
    [nop]).

