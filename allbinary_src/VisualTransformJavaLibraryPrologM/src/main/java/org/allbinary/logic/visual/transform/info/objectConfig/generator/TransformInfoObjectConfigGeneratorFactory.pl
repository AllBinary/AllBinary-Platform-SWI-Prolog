% Generated Code Do Not Modify

jclass('JcTransformInfoObjectConfigGeneratorFactory', 'JObject', ['JcTransformInfoObjectConfigGeneratorFactoryInterface'], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.visual.transform.info.objectConfig.generator', class).

jmethod('JcTransformInfoObjectConfigGeneratorFactory', s, jclinit, [],
    [nop,
        set(sf('JcTransformInfoObjectConfigGeneratorFactory', 'instance'), new('JcTransformInfoObjectConfigGeneratorFactory', []))]).

    
jmethod('JcTransformInfoObjectConfigGeneratorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformInfoObjectConfigGeneratorFactory', 'instance'))]).

    
jmethod('JcTransformInfoObjectConfigGeneratorFactory', s, jnew, [],
    [ret(alloc('JcTransformInfoObjectConfigGeneratorFactory', jinit_JcTransformInfoObjectConfigGeneratorFactory, [], false))]).

jmethod('JcTransformInfoObjectConfigGeneratorFactory', i, jinit_JcTransformInfoObjectConfigGeneratorFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTransformInfoObjectConfigGeneratorFactory', i, jm_getInstance, [l_transformInfoInterface],
    [nop,
        local(l_type, send(send(l_transformInfoInterface, jm_getObjectConfigInterface, []), jm_getOutputTypeName, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Generating Instance for type: "), str(l_type)), this, fld(l_commonStrings, f_GET_INSTANCE)]))], []),
        if(or(or(eq(l_type, null), eq(send(l_type, jm_compareTo, [fld(scall('JcInputOutputTypeData', jm_getInstance, []), f_RESPONSE)]), 0)), send(l_transformInfoInterface, jm_isChild, [])), [
            ret(new('JcBasicGenerator', []))], [
            if(eq(send(l_type, jm_compareTo, [fld(scall('JcInputOutputTypeData', jm_getInstance, []), f_FILE)]), 0), [
            ret(new('JcStoreFileGenerator', [l_transformInfoInterface]))], [
            throw(new('JcException', ["No Such TransformInfoObjectConfigGenerator Type"]))])])]).

