% Generated Code Do Not Modify

jclass('JcTransformInfoObjectConfigNoManipulationFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.visual.transform.info.objectConfig', class).

jmethod('JcTransformInfoObjectConfigNoManipulationFactory', s, jclinit, [],
    [nop,
        set(sf('JcTransformInfoObjectConfigNoManipulationFactory', 'instance'), new('JcTransformInfoObjectConfigNoManipulationFactory', []))]).

    
jmethod('JcTransformInfoObjectConfigNoManipulationFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformInfoObjectConfigNoManipulationFactory', 'instance'))]).

    
jmethod('JcTransformInfoObjectConfigNoManipulationFactory', s, jnew, [],
    [ret(alloc('JcTransformInfoObjectConfigNoManipulationFactory', jinit_JcTransformInfoObjectConfigNoManipulationFactory, [], false))]).

jmethod('JcTransformInfoObjectConfigNoManipulationFactory', i, jinit_JcTransformInfoObjectConfigNoManipulationFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTransformInfoObjectConfigNoManipulationFactory', i, jm_getInstance, [l_transformInfoInterface, l_objectConfigFileAbPath],
    [nop,
        try([
            local(l_transformInfoObjectConfigData, scall('JcTransformInfoObjectConfigData', jm_getInstance, [])),
            local(l_data, send(new('JcCryptFileReader', [fld(l_transformInfoObjectConfigData, f_UNCRYPTED_EXTENSION), fld(send(l_transformInfoObjectConfigData, jm_getInstance, []), f_ENCRYPTED_EXTENSION)]), jm_get, [l_objectConfigFileAbPath])),
            ret(new('JcTransformInfoObjectConfig', [l_transformInfoInterface, scall('JcDomDocumentHelper', jm_create, [l_data])]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Could Not Load Object Config", this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            throw(l_e)])], none)]).

