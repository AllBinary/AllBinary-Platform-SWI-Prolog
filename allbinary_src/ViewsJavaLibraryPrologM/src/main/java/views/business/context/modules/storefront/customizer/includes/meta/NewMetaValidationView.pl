% Generated Code Do Not Modify

jclass('JcNewMetaValidationView', 'JcMetaView', ['JcValidationComponentInterface'], [f_logUtil_NewMetaValidationView = null], [], 'views.business.context.modules.storefront.customizer.includes.meta', class).

jmethod('JcNewMetaValidationView', s, jclinit, [],
    [nop,
        do(scall('JcMetaView', jclinit, []))]).

    
jmethod('JcNewMetaValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcNewMetaValidationView', jinit_JcNewMetaValidationView, [l_transformInfoInterface], false))]).

jmethod('JcNewMetaValidationView', i, jinit_JcNewMetaValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcMetaView', jinit_JcMetaView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_NewMetaValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcNewMetaValidationView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNewMetaValidationView', i, jm_isValid, [],
    [nop,
        try([
            block([
                do(send(scall('JcCustomizerUtil', jm_getInstance, []), jm_insert, [send(this, jm_getTransformInfoInterface, []), this]))]),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_NewMetaValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcNewMetaValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_NewMetaValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcNewMetaValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNewMetaValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcNewMetaValidationView', i, jm_view, [],
    [nop,
        ret(send(scall('JcValidationOnlyTempUtil', jm_getInstance, []), jm_view, [this]))]).

    
jmethod('JcNewMetaValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcMetaView', jm_getTransformInfoInterface, []))]).

