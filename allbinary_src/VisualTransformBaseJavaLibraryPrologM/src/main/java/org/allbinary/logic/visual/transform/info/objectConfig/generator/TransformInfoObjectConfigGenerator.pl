% Generated Code Do Not Modify

jclass('JcTransformInfoObjectConfigGenerator', 'JObject', ['JcTransformInfoObjectConfigGeneratorInterface'], [f_commonStrings = null], [], 'org.allbinary.logic.visual.transform.info.objectConfig.generator', class).

jmethod('JcTransformInfoObjectConfigGenerator', s, jclinit, [],
    [nop]).

jmethod('JcTransformInfoObjectConfigGenerator', s, jnew, [],
    [ret(alloc('JcTransformInfoObjectConfigGenerator', jinit_JcTransformInfoObjectConfigGenerator, [], false))]).

jmethod('JcTransformInfoObjectConfigGenerator', i, jinit_JcTransformInfoObjectConfigGenerator, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcTransformInfoObjectConfigGenerator', i, jm_process, [l_input],
    [nop,
        throw(new('JcRuntimeException', []))]).

