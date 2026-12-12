% Generated Code Do Not Modify

jclass('JcOverrideStoreTransformInfoObjectConfig', 'JcGenericStoreTransformInfoObjectConfig', [], [], [], 'org.allbinary.logic.visual.transform.info.objectConfig', class).

jmethod('JcOverrideStoreTransformInfoObjectConfig', s, jclinit, [],
    [nop,
        do(scall('JcGenericStoreTransformInfoObjectConfig', jclinit, []))]).

    
jmethod('JcOverrideStoreTransformInfoObjectConfig', s, jnew, [l_abeClientInformation, l_transformInfoInterface],
    [ret(alloc('JcOverrideStoreTransformInfoObjectConfig', jinit_JcOverrideStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface], false))]).

jmethod('JcOverrideStoreTransformInfoObjectConfig', i, jinit_JcOverrideStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcGenericStoreTransformInfoObjectConfig', jinit_JcGenericStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface]))]).

    
jmethod('JcOverrideStoreTransformInfoObjectConfig', s, jnew, [l_abeClientInformation, l_transformInfoInterface, l_document],
    [ret(alloc('JcOverrideStoreTransformInfoObjectConfig', jinit_JcOverrideStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_document], false))]).

jmethod('JcOverrideStoreTransformInfoObjectConfig', i, jinit_JcOverrideStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_document],
    [nop,
        do(nv(this, 'JcGenericStoreTransformInfoObjectConfig', jinit_JcGenericStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_document])),
        do(send(this, jm_setDocument, [send(this, jm_generate, [send(this, jm_toXmlDoc, [])])]))]).

    
jmethod('JcOverrideStoreTransformInfoObjectConfig', s, jnew, [l_abeClientInformation, l_transformInfoInterface, l_name, l_type],
    [ret(alloc('JcOverrideStoreTransformInfoObjectConfig', jinit_JcOverrideStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_name, l_type], false))]).

jmethod('JcOverrideStoreTransformInfoObjectConfig', i, jinit_JcOverrideStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_name, l_type],
    [nop,
        do(nv(this, 'JcGenericStoreTransformInfoObjectConfig', jinit_JcGenericStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_name, l_type])),
        do(send(this, jm_setDocument, [send(this, jm_generate, [send(this, jm_toXmlDoc, [])])]))]).

    
jmethod('JcOverrideStoreTransformInfoObjectConfig', i, jm_generate, [l_objectConfigDocument],
    [nop,
        if(any([and(ne(l_objectConfigDocument, null), not(inst(l_objectConfigDocument, 'JcDocument')))]), [ret(sup(this, 'JcGenericStoreTransformInfoObjectConfig', jm_generate, [l_objectConfigDocument]))], []),
        local(l_newObjectConfigDocument, sup(this, 'JcGenericStoreTransformInfoObjectConfig', jm_generate, [l_objectConfigDocument])),
        ret(l_newObjectConfigDocument)]).

