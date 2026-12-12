% Generated Code Do Not Modify

jclass('JcTransformInfoCustomUriTransformer', 'JcBasicTransformer', [], [], [], 'org.allbinary.logic.visual.transform', class).

jmethod('JcTransformInfoCustomUriTransformer', s, jclinit, [],
    [nop,
        do(scall('JcBasicTransformer', jclinit, []))]).

    
jmethod('JcTransformInfoCustomUriTransformer', s, jnew, [l_abeClientInformation, l_transformInfoInterface],
    [ret(alloc('JcTransformInfoCustomUriTransformer', jinit_JcTransformInfoCustomUriTransformer, [l_abeClientInformation, l_transformInfoInterface], false))]).

jmethod('JcTransformInfoCustomUriTransformer', i, jinit_JcTransformInfoCustomUriTransformer, [l_abeClientInformation, l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcBasicTransformer', jinit_JcBasicTransformer, [l_abeClientInformation, l_transformInfoInterface])),
        local(l_transformInfoObjectConfigInterface, send(scall('JcTransformInfoObjectConfigAndManipulatorFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, l_transformInfoInterface])),
        do(send(this, jm_setURIResolver, [new('JcCustomUriResolver', [send(l_transformInfoObjectConfigInterface, jm_getImportUriPath, []), send(this, jm_getURIResolver, [])])]))]).

