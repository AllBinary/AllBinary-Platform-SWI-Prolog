% Generated Code Do Not Modify

jclass('JcTransformInfoTableTag', 'JcTableTag', [], [], [], 'tags.transform.info', class).

jmethod('JcTransformInfoTableTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcTransformInfoTableTag', s, jnew, [],
    [ret(alloc('JcTransformInfoTableTag', jinit_JcTransformInfoTableTag, [], false))]).

jmethod('JcTransformInfoTableTag', i, jinit_JcTransformInfoTableTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcTransformInfoHelperFactory', [])]))]).

