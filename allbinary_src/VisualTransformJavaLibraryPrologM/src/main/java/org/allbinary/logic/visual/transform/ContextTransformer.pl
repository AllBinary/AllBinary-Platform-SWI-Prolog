% Generated Code Do Not Modify

jclass('JcContextTransformer', 'JcBasicTransformer', [], [], [], 'org.allbinary.logic.visual.transform', class).

jmethod('JcContextTransformer', s, jclinit, [],
    [nop,
        do(scall('JcBasicTransformer', jclinit, []))]).

    
jmethod('JcContextTransformer', s, jnew, [l_abeClientInformation, l_transformInfoInterface],
    [ret(alloc('JcContextTransformer', jinit_JcContextTransformer, [l_abeClientInformation, l_transformInfoInterface], false))]).

jmethod('JcContextTransformer', i, jinit_JcContextTransformer, [l_abeClientInformation, l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcBasicTransformer', jinit_JcBasicTransformer, [l_abeClientInformation, l_transformInfoInterface])),
        do(send(this, jm_setURIResolver, [new('JcContextUriResolver', [send(this, jm_getURIResolver, [])])]))]).

