% Generated Code Do Not Modify

jclass('JcTransformInfoEntityFactory', 'JObject', [], [], [], 'org.allbinary.data.tables.transform.info', class).

jmethod('JcTransformInfoEntityFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcTransformInfoEntityFactory', s, jnew, [],
    [ret(alloc('JcTransformInfoEntityFactory', jinit_JcTransformInfoEntityFactory, [], false))]).

jmethod('JcTransformInfoEntityFactory', i, jinit_JcTransformInfoEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTransformInfoEntityFactory', s, jm_getInstance, [l_transformInfoObjectConfigGeneratorFactoryInterface, l_transformInfoObjectConfigAndManipulatorFactoryInterface, l_transformInfoFactoryInterface],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            ret(new('JcTransformInfoEntity', [l_transformInfoObjectConfigGeneratorFactoryInterface, l_transformInfoObjectConfigAndManipulatorFactoryInterface, l_transformInfoFactoryInterface]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "TransformInfoEntityFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

