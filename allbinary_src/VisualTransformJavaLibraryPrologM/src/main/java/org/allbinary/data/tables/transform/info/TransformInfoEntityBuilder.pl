% Generated Code Do Not Modify

jclass('JcTransformInfoEntityBuilder', 'JObject', [], [], [], 'org.allbinary.data.tables.transform.info', class).

jmethod('JcTransformInfoEntityBuilder', s, jclinit, [],
    [nop]).

jmethod('JcTransformInfoEntityBuilder', s, jnew, [],
    [ret(alloc('JcTransformInfoEntityBuilder', jinit_JcTransformInfoEntityBuilder, [], false))]).

jmethod('JcTransformInfoEntityBuilder', i, jinit_JcTransformInfoEntityBuilder, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTransformInfoEntityBuilder', s, jm_getInstance, [],
    [nop,
        ret(scall('JcTransformInfoEntityFactory', jm_getInstance, [scall('JcTransformInfoObjectConfigGeneratorFactory', jm_getInstance, []), scall('JcTransformInfoObjectConfigAndManipulatorFactory', jm_getInstance, []), scall('JcTransformInfoHttpStoreFactory', jm_getInstance, [])]))]).

