% Generated Code Do Not Modify

jclass('JcBasicOptionItemsTag', 'JcTableTag', [], [f_propertiesHashMap_BasicOptionItemsTag = null], [], 'admin.tags', class).

jmethod('JcBasicOptionItemsTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcBasicOptionItemsTag', s, jnew, [],
    [ret(alloc('JcBasicOptionItemsTag', jinit_JcBasicOptionItemsTag, [], false))]).

jmethod('JcBasicOptionItemsTag', i, jinit_JcBasicOptionItemsTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcBasicOptionItemsHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcBasicOptionItemsRequestHelperFactory', [])]))]).

