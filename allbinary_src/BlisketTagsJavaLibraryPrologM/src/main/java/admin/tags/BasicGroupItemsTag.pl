% Generated Code Do Not Modify

jclass('JcBasicGroupItemsTag', 'JcTableTag', [], [f_propertiesHashMap_BasicGroupItemsTag = null], [], 'admin.tags', class).

jmethod('JcBasicGroupItemsTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcBasicGroupItemsTag', s, jnew, [],
    [ret(alloc('JcBasicGroupItemsTag', jinit_JcBasicGroupItemsTag, [], false))]).

jmethod('JcBasicGroupItemsTag', i, jinit_JcBasicGroupItemsTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcBasicGroupItemsHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcBasicGroupItemsRequestHelperFactory', [])]))]).

