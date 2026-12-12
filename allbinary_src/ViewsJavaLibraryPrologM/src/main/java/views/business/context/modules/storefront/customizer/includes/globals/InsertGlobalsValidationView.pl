% Generated Code Do Not Modify

jclass('JcInsertGlobalsValidationView', 'JcGlobalsView', ['JcValidationComponentInterface'], [f_logUtil_InsertGlobalsValidationView = null], [], 'views.business.context.modules.storefront.customizer.includes.globals', class).

jmethod('JcInsertGlobalsValidationView', s, jclinit, [],
    [nop,
        do(scall('JcGlobalsView', jclinit, []))]).

    
jmethod('JcInsertGlobalsValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcInsertGlobalsValidationView', jinit_JcInsertGlobalsValidationView, [l_transformInfoInterface], false))]).

jmethod('JcInsertGlobalsValidationView', i, jinit_JcInsertGlobalsValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcGlobalsView', jinit_JcGlobalsView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_InsertGlobalsValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcInsertGlobalsValidationView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcInsertGlobalsValidationView', i, jm_isValid, [],
    [nop,
        try([
            local(l_isValid, true),
            do(send(scall('JcCustomizerUtil', jm_getInstance, []), jm_insert, [send(this, jm_getTransformInfoInterface, []), this])),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_InsertGlobalsValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcInsertGlobalsValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_InsertGlobalsValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcInsertGlobalsValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcInsertGlobalsValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcInsertGlobalsValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcGlobalsView', jm_getTransformInfoInterface, []))]).

