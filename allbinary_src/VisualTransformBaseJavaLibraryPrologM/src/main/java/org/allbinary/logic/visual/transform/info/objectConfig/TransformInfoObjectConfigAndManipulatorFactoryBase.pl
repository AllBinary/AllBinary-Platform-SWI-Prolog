% Generated Code Do Not Modify

jclass('JcTransformInfoObjectConfigAndManipulatorFactoryBase', 'JObject', ['JcTransformInfoObjectConfigAndManipulatorFactoryInterface'], [f_commonStrings = null], [], 'org.allbinary.logic.visual.transform.info.objectConfig', class).

jmethod('JcTransformInfoObjectConfigAndManipulatorFactoryBase', s, jclinit, [],
    [nop]).

jmethod('JcTransformInfoObjectConfigAndManipulatorFactoryBase', s, jnew, [],
    [ret(alloc('JcTransformInfoObjectConfigAndManipulatorFactoryBase', jinit_JcTransformInfoObjectConfigAndManipulatorFactoryBase, [], false))]).

jmethod('JcTransformInfoObjectConfigAndManipulatorFactoryBase', i, jinit_JcTransformInfoObjectConfigAndManipulatorFactoryBase, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcTransformInfoObjectConfigAndManipulatorFactoryBase', i, jm_getInstance, [l_abeClientInformation, l_transformInfoInterface, l_objectConfigFileAbPath],
    [ret(overload(this, [jm_getInstance__1, jm_getInstance__2], [['L:JcAbeClientInformationInterface', 'L:JcTransformInfoInterface', 'L:JcAbPath'], ['L:JcAbeClientInformationInterface', 'L:JcTransformInfoInterface', 'L:JcDocument']], [l_abeClientInformation, l_transformInfoInterface, l_objectConfigFileAbPath]))]).

jmethod('JcTransformInfoObjectConfigAndManipulatorFactoryBase', i, jm_getInstance__1, [l_abeClientInformation, l_transformInfoInterface, l_objectConfigFileAbPath],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcTransformInfoObjectConfigAndManipulatorFactoryBase', i, jm_getInstance, [l_abeClientInformation, l_transformInfoInterface],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcTransformInfoObjectConfigAndManipulatorFactoryBase', i, jm_getInstance__2, [l_abeClientInformation, l_transformInfoInterface, l_document],
    [nop,
        throw(new('JcRuntimeException', []))]).

