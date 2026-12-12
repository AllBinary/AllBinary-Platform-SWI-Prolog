% Generated Code Do Not Modify

jclass('JcPermissionItemsTag', 'JcTableTag', [], [], [], 'admin.tags', class).

jmethod('JcPermissionItemsTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcPermissionItemsTag', s, jnew, [],
    [ret(alloc('JcPermissionItemsTag', jinit_JcPermissionItemsTag, [], false))]).

jmethod('JcPermissionItemsTag', i, jinit_JcPermissionItemsTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcPermissionItemsHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcPermissionItemsRequestHelperFactory', [])]))]).

