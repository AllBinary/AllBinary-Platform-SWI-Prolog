% Generated Code Do Not Modify

jclass('JcStoreTransformer', 'JcBasicTransformer', [], [], [], 'org.allbinary.logic.visual.transform', class).

jmethod('JcStoreTransformer', s, jclinit, [],
    [nop,
        do(scall('JcBasicTransformer', jclinit, []))]).

    
jmethod('JcStoreTransformer', s, jnew, [l_abeClientInformation, l_transformInfoInterface],
    [ret(alloc('JcStoreTransformer', jinit_JcStoreTransformer, [l_abeClientInformation, l_transformInfoInterface], false))]).

jmethod('JcStoreTransformer', i, jinit_JcStoreTransformer, [l_abeClientInformation, l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcBasicTransformer', jinit_JcBasicTransformer, [l_abeClientInformation, l_transformInfoInterface])),
        do(send(this, jm_setURIResolver, [new('JcStoreUriResolver', [send(this, jm_getTransformInfoInterface, []), send(this, jm_getURIResolver, [])])]))]).

