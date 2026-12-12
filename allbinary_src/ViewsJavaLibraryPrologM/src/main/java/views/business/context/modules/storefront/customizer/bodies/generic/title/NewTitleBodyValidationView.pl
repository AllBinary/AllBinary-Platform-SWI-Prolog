% Generated Code Do Not Modify

jclass('JcNewTitleBodyValidationView', 'JcTitleBodyCustomizerView', ['JcValidationComponentInterface'], [f_logUtil_NewTitleBodyValidationView = null], [], 'views.business.context.modules.storefront.customizer.bodies.generic.title', class).

jmethod('JcNewTitleBodyValidationView', s, jclinit, [],
    [nop,
        do(scall('JcTitleBodyCustomizerView', jclinit, []))]).

    
jmethod('JcNewTitleBodyValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcNewTitleBodyValidationView', jinit_JcNewTitleBodyValidationView, [l_transformInfoInterface], false))]).

jmethod('JcNewTitleBodyValidationView', i, jinit_JcNewTitleBodyValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcTitleBodyCustomizerView', jinit_JcTitleBodyCustomizerView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_NewTitleBodyValidationView), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_NewTitleBodyValidationView), jm_putF, [cat(str("View Name: "), str(send(l_transformInfoInterface, jm_getName, []))), this, "NewTitleBodyValidationView()"]))], []),
        set(fld(this, f_titleBody), new('JcTitleBodyValidation', []))]).

    
jmethod('JcNewTitleBodyValidationView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNewTitleBodyValidationView', i, jm_isValid, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_NewTitleBodyValidationView), jm_putF, [cat(str("View Name: "), str(send(send(this, jm_getTransformInfoInterface, []), jm_getName, []))), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            block([
                do(send(scall('JcCustomizerUtil', jm_getInstance, []), jm_insert, [send(this, jm_getTransformInfoInterface, []), fld(this, f_titleBody)]))]),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_NewTitleBodyValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcNewTitleBodyValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_titleBody), jm_validationInfo, [])])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_NewTitleBodyValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcNewTitleBodyValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNewTitleBodyValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcNewTitleBodyValidationView', i, jm_view, [],
    [nop,
        ret(send(scall('JcValidationOnlyTempUtil', jm_getInstance, []), jm_view, [this]))]).

    
jmethod('JcNewTitleBodyValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcTitleBodyCustomizerView', jm_getTransformInfoInterface, []))]).

