% Generated Code Do Not Modify

jclass('JcTransformGeneratorUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.visual.transform.generator', class).

jmethod('JcTransformGeneratorUtil', s, jclinit, [],
    [nop,
        set(sf('JcTransformGeneratorUtil', 'instance'), new('JcTransformGeneratorUtil', []))]).

    
jmethod('JcTransformGeneratorUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformGeneratorUtil', 'instance'))]).

    
jmethod('JcTransformGeneratorUtil', s, jnew, [],
    [ret(alloc('JcTransformGeneratorUtil', jinit_JcTransformGeneratorUtil, [], false))]).

jmethod('JcTransformGeneratorUtil', i, jinit_JcTransformGeneratorUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTransformGeneratorUtil', i, jm_generate, [l_abeClientInformation, l_transformInfoInterface, l_ownerTransformInfoInterface],
    [ret(overload(this, [jm_generate__1, jm_generate__2], [['L:JcAbeClientInformationInterface', 'L:JcTransformInfoInterface', 'L:JcTransformInfoInterface'], ['L:JcAbeClientInformationInterface', 'L:JcTransformInfoDomNode', 'L:JcTransformInfoInterface']], [l_abeClientInformation, l_transformInfoInterface, l_ownerTransformInfoInterface]))]).

jmethod('JcTransformGeneratorUtil', i, jm_generate__1, [l_abeClientInformation, l_transformInfoInterface, l_ownerTransformInfoInterface],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Generating View: "), str(send(l_transformInfoInterface, jm_getName, []))), this, "generate()"]))], []),
            local(l_componentInterface, send(scall('JcTransformFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, send(l_transformInfoInterface, jm_getName, []), l_ownerTransformInfoInterface])),
            local(l_result, send(l_componentInterface, jm_view, [])),
            local(l_httpTransformInfoInterface, send(l_componentInterface, jm_getTransformInfoInterface, [])),
            local(l_inputOutputTypeData, scall('JcInputOutputTypeData', jm_getInstance, [])),
            if(cmp(ge, send(l_result, jm_indexOf, ["<HTML>"]), 0), [
                do(send(send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, []), jm_put, [fld(l_inputOutputTypeData, f_NAME), fld(l_inputOutputTypeData, f_DEFAULT)]))], [
                do(send(send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, []), jm_put, [fld(l_inputOutputTypeData, f_NAME), fld(l_inputOutputTypeData, f_DEFAULT_FRAGMENT)]))]),
            do(send(new('JcStoreFileGenerator', [send(l_componentInterface, jm_getTransformInfoInterface, [])]), jm_process, [l_result]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate a view", this, "generate()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcTransformGeneratorUtil', i, jm_generate__2, [l_abeClientInformation, l_transformInfoDomNode, l_ownerTransformInfoInterface],
    [nop,
        do(send(this, jm_generate, [l_abeClientInformation, send(l_transformInfoDomNode, jm_getTransformInfoInterface, []), l_ownerTransformInfoInterface]))]).

