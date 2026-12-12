% Generated Code Do Not Modify

jclass('JcTransformInfoHttpStoreNoManipulation', 'JcTransformInfoHttpStore', [], [], [], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfoHttpStoreNoManipulation', s, jclinit, [],
    [nop,
        do(scall('JcTransformInfoHttpStore', jclinit, []))]).

    
jmethod('JcTransformInfoHttpStoreNoManipulation', s, jnew, [l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcTransformInfoHttpStoreNoManipulation', jinit_JcTransformInfoHttpStoreNoManipulation, [l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcTransformInfoHttpStoreNoManipulation', i, jinit_JcTransformInfoHttpStoreNoManipulation, [l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTransformInfoHttpStore', jinit_JcTransformInfoHttpStore, [l_propertiesHashMap, l_pageContext]))]).

    
jmethod('JcTransformInfoHttpStoreNoManipulation', i, jm_setObjectConfigFile, [l_value],
    [nop,
        do(send(this, jm_setObjectConfigFileName, [l_value])),
        do(send(this, jm_setObjectConfigInterface, [send(scall('JcTransformInfoObjectConfigNoManipulationFactory', jm_getInstance, []), jm_getInstance, [this, send(this, jm_getObjectConfigFilePath, [])])]))]).

    
jmethod('JcTransformInfoHttpStoreNoManipulation', i, jm_setObjectConfig, [l_value],
    [nop,
        throw(new('JcException', ["Should not set from config"]))]).

