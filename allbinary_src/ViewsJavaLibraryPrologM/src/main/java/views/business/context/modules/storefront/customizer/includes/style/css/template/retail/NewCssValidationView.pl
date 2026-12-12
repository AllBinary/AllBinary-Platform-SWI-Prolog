% Generated Code Do Not Modify

jclass('JcNewCssValidationView', 'JcCssCustomizerView', ['JcValidationComponentInterface'], [f_logUtil_NewCssValidationView = null], [], 'views.business.context.modules.storefront.customizer.includes.style.css.template.retail', class).

jmethod('JcNewCssValidationView', s, jclinit, [],
    [nop,
        do(scall('JcCssCustomizerView', jclinit, []))]).

    
jmethod('JcNewCssValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcNewCssValidationView', jinit_JcNewCssValidationView, [l_transformInfoInterface], false))]).

jmethod('JcNewCssValidationView', i, jinit_JcNewCssValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcCssCustomizerView', jinit_JcCssCustomizerView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_NewCssValidationView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_styleValidationInterface), new('JcCssStyleValidation', []))]).

    
jmethod('JcNewCssValidationView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNewCssValidationView', i, jm_isValid, [],
    [nop,
        try([
            block([
                do(send(scall('JcCustomizerUtil', jm_getInstance, []), jm_insert, [send(this, jm_getTransformInfoInterface, []), fld(this, f_styleValidationInterface)]))]),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_NewCssValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcNewCssValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_styleValidationInterface), jm_validationInfo, [])])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_NewCssValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcNewCssValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNewCssValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcNewCssValidationView', i, jm_view, [],
    [nop,
        ret(send(scall('JcValidationOnlyTempUtil', jm_getInstance, []), jm_view, [this]))]).

    
jmethod('JcNewCssValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcCssCustomizerView', jm_getTransformInfoInterface, []))]).

