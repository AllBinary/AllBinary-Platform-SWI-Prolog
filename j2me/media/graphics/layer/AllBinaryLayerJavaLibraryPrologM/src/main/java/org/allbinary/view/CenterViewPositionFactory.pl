% Generated Code Do Not Modify

jclass('JcCenterViewPositionFactory', 'JcCenterStaticViewPositionFactory', [], [], [], 'org.allbinary.view', class).

jmethod('JcCenterViewPositionFactory', s, jclinit, [],
    [nop,
        do(scall('JcCenterStaticViewPositionFactory', jclinit, []))]).

jmethod('JcCenterViewPositionFactory', s, jnew, [],
    [ret(alloc('JcCenterViewPositionFactory', jinit_JcCenterViewPositionFactory, [], false))]).

jmethod('JcCenterViewPositionFactory', i, jinit_JcCenterViewPositionFactory, [],
    [do(nv(this, 'JcCenterStaticViewPositionFactory', jinit_JcCenterStaticViewPositionFactory, []))]).

