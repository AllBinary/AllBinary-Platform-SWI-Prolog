% Generated Code Do Not Modify

jclass('JcUpdateOrderTag', 'JcTableTag', [], [], [], 'admin.tags', class).

jmethod('JcUpdateOrderTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcUpdateOrderTag', s, jnew, [],
    [ret(alloc('JcUpdateOrderTag', jinit_JcUpdateOrderTag, [], false))]).

jmethod('JcUpdateOrderTag', i, jinit_JcUpdateOrderTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcUpdateOrderHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcUpdateOrderHelperFactory', [])]))]).

