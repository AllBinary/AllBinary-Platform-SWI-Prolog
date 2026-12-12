% Generated Code Do Not Modify

jclass('JcWorkFlowTag', 'JcTableTag', [], [], [], 'admin.tags', class).

jmethod('JcWorkFlowTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcWorkFlowTag', s, jnew, [],
    [ret(alloc('JcWorkFlowTag', jinit_JcWorkFlowTag, [], false))]).

jmethod('JcWorkFlowTag', i, jinit_JcWorkFlowTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcWorkFlowHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcWorkFlowHelperFactory', [])]))]).

