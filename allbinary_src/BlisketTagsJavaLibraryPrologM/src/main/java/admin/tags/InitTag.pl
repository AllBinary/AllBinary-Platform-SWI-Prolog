% Generated Code Do Not Modify

jclass('JcInitTag', 'JcTableTag', [], [], [], 'admin.tags', class).

jmethod('JcInitTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcInitTag', s, jnew, [],
    [ret(alloc('JcInitTag', jinit_JcInitTag, [], false))]).

jmethod('JcInitTag', i, jinit_JcInitTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcInitHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcInitHelperFactory', [])]))]).

