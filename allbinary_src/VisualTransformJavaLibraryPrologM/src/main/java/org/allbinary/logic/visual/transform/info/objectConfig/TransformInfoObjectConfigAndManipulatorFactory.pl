% Generated Code Do Not Modify

jclass('JcTransformInfoObjectConfigAndManipulatorFactory', 'JcTransformInfoObjectConfigAndManipulatorFactoryBase', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.visual.transform.info.objectConfig', class).

jmethod('JcTransformInfoObjectConfigAndManipulatorFactory', s, jclinit, [],
    [nop,
        do(scall('JcTransformInfoObjectConfigAndManipulatorFactoryBase', jclinit, [])),
        set(sf('JcTransformInfoObjectConfigAndManipulatorFactory', 'instance'), new('JcTransformInfoObjectConfigAndManipulatorFactory', []))]).

    
jmethod('JcTransformInfoObjectConfigAndManipulatorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformInfoObjectConfigAndManipulatorFactory', 'instance'))]).

    
jmethod('JcTransformInfoObjectConfigAndManipulatorFactory', s, jnew, [],
    [ret(alloc('JcTransformInfoObjectConfigAndManipulatorFactory', jinit_JcTransformInfoObjectConfigAndManipulatorFactory, [], false))]).

jmethod('JcTransformInfoObjectConfigAndManipulatorFactory', i, jinit_JcTransformInfoObjectConfigAndManipulatorFactory, [],
    [nop,
        do(nv(this, 'JcTransformInfoObjectConfigAndManipulatorFactoryBase', jinit_JcTransformInfoObjectConfigAndManipulatorFactoryBase, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTransformInfoObjectConfigAndManipulatorFactory', i, jm_getInstance, [l_abeClientInformation, l_transformInfoInterface, l_objectConfigFileAbPath],
    [ret(overload(this, [jm_getInstance__1, jm_getInstance__2], [['L:JcAbeClientInformationInterface', 'L:JcTransformInfoInterface', 'L:JcAbPath'], ['L:JcAbeClientInformationInterface', 'L:JcTransformInfoInterface', 'L:JcDocument']], [l_abeClientInformation, l_transformInfoInterface, l_objectConfigFileAbPath]))]).

jmethod('JcTransformInfoObjectConfigAndManipulatorFactory', i, jm_getInstance__1, [l_abeClientInformation, l_transformInfoInterface, l_objectConfigFileAbPath],
    [nop,
        try([
            local(l_data, send(new('JcCryptFileReader', [fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_UNCRYPTED_EXTENSION), fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)]), jm_get, [l_objectConfigFileAbPath])),
            ret(send(this, jm_getInstance, [l_abeClientInformation, l_transformInfoInterface, scall('JcDomDocumentHelper', jm_create, [l_data])]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Could Not Load Object Config", scall('JcTransformInfoObjectConfigAndManipulatorFactory', jm_getInstance, []), fld(fld(this, f_commonStrings), f_GET_INSTANCE), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcTransformInfoObjectConfigAndManipulatorFactory', i, jm_getInstance, [l_abeClientInformation, l_transformInfoInterface],
    [nop,
        try([
            local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
            if(and(ne(l_transformInfoInterface, null), not(send(l_stringValidationUtil, jm_isEmpty, [send(l_transformInfoInterface, jm_getStoreName, [])]))), [
                ret(new('JcGenericStoreTransformInfoObjectConfig', [l_abeClientInformation, l_transformInfoInterface]))], [
                ret(new('JcTransformInfoObjectConfig', [l_transformInfoInterface]))])], [c(['JcException'], l_e, [
            local(l_error, "Failed To Get Instance: "),
            if(ne(l_transformInfoInterface, null), [
                set(l_error, cat(str(l_error), str(send(l_transformInfoInterface, jm_getName, []))))], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), scall('JcTransformInfoObjectConfigAndManipulatorFactory', jm_getInstance, []), fld(fld(this, f_commonStrings), f_GET_INSTANCE), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcTransformInfoObjectConfigAndManipulatorFactory', i, jm_getInstance__2, [l_abeClientInformation, l_transformInfoInterface, l_document],
    [nop,
        try([
            local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
            if(and(ne(l_transformInfoInterface, null), not(send(l_stringValidationUtil, jm_isEmpty, [send(l_transformInfoInterface, jm_getStoreName, [])]))), [
                ret(new('JcGenericStoreTransformInfoObjectConfig', [l_abeClientInformation, l_transformInfoInterface, l_document]))], [
                ret(new('JcTransformInfoObjectConfig', [l_transformInfoInterface, l_document]))])], [c(['JcException'], l_e, [
            local(l_error, "Failed To Get Instance: "),
            if(ne(l_transformInfoInterface, null), [
                set(l_error, cat(str(l_error), str(send(l_transformInfoInterface, jm_getName, []))))], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), scall('JcTransformInfoObjectConfigAndManipulatorFactory', jm_getInstance, []), "getInstance(document)", l_e]))], []),
            throw(l_e)])], none)]).

