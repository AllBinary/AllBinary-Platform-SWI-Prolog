% Generated Code Do Not Modify

jclass('JcXmlOptionItemsTag', 'JcTableTag', [], [], [], 'admin.tags', class).

jmethod('JcXmlOptionItemsTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcXmlOptionItemsTag', s, jnew, [],
    [ret(alloc('JcXmlOptionItemsTag', jinit_JcXmlOptionItemsTag, [], false))]).

jmethod('JcXmlOptionItemsTag', i, jinit_JcXmlOptionItemsTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcXmlOptionItemsHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcXmlOptionItemsRequestHelperFactory', [])]))]).

