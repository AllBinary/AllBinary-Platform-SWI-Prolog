% Generated Code Do Not Modify

jclass('JcLogTag', 'JcTableTag', [], [], [], 'admin.tags', class).

jmethod('JcLogTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcLogTag', s, jnew, [],
    [ret(alloc('JcLogTag', jinit_JcLogTag, [], false))]).

jmethod('JcLogTag', i, jinit_JcLogTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcLogHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcLogHelperFactory', [])]))]).

