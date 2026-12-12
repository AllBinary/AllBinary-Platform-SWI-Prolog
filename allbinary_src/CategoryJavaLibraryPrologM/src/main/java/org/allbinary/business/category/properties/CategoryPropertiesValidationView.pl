% Generated Code Do Not Modify

jclass('JcCategoryPropertiesValidationView', 'JcCategoryPropertiesView', ['JcValidationInterface'], [f_logUtil = null], [], 'org.allbinary.business.category.properties', class).

jmethod('JcCategoryPropertiesValidationView', s, jclinit, [],
    [nop,
        do(scall('JcCategoryPropertiesView', jclinit, []))]).

    
jmethod('JcCategoryPropertiesValidationView', s, jnew, [l_categoryPropertiesInterface],
    [ret(alloc('JcCategoryPropertiesValidationView', jinit_JcCategoryPropertiesValidationView, [l_categoryPropertiesInterface], false))]).

jmethod('JcCategoryPropertiesValidationView', i, jinit_JcCategoryPropertiesValidationView, [l_categoryPropertiesInterface],
    [nop,
        do(nv(this, 'JcCategoryPropertiesView', jinit_JcCategoryPropertiesView, [l_categoryPropertiesInterface])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCategoryPropertiesValidationView', i, jm_isValid, [],
    [nop,
        ret(send(fld(this, f_categoryPropertiesInterface), jm_isValid, []))]).

    
jmethod('JcCategoryPropertiesValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_categoryPropertiesInterface), jm_validationInfo, [])])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation info error", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Data")])], none)]).

    
jmethod('JcCategoryPropertiesValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcCategoryPropertiesValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

