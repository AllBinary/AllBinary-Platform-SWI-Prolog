% Generated Code Do Not Modify

jclass('JcSpecialItemsTag', 'JcTableTag', [], [], [], 'admin.tags', class).

jmethod('JcSpecialItemsTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcSpecialItemsTag', s, jnew, [],
    [ret(alloc('JcSpecialItemsTag', jinit_JcSpecialItemsTag, [], false))]).

jmethod('JcSpecialItemsTag', i, jinit_JcSpecialItemsTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcSpecialItemsHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcSpecialItemsRequestHelperFactory', [])]))]).

