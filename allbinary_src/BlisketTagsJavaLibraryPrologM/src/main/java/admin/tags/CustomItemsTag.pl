% Generated Code Do Not Modify

jclass('JcCustomItemsTag', 'JcTableTag', [], [], [], 'admin.tags', class).

jmethod('JcCustomItemsTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcCustomItemsTag', s, jnew, [],
    [ret(alloc('JcCustomItemsTag', jinit_JcCustomItemsTag, [], false))]).

jmethod('JcCustomItemsTag', i, jinit_JcCustomItemsTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcCustomItemsHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcCustomItemsRequestHelperFactory', [])]))]).

