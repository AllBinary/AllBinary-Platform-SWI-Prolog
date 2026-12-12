% Generated Code Do Not Modify

jclass('JcValidationStoreFrontStatisticsView', 'JcStoreFrontStatisticsComponent', ['JcValidationComponentInterface'], [f_logUtil_ValidationStoreFrontStatisticsView = null, f_newStoreFrontInterface_ValidationStoreFrontStatisticsView = null], [], 'views.admin.storefront.statistics', class).

jmethod('JcValidationStoreFrontStatisticsView', s, jclinit, [],
    [nop,
        do(scall('JcStoreFrontStatisticsComponent', jclinit, []))]).

    
jmethod('JcValidationStoreFrontStatisticsView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcValidationStoreFrontStatisticsView', jinit_JcValidationStoreFrontStatisticsView, [l_transformInfoInterface], false))]).

jmethod('JcValidationStoreFrontStatisticsView', i, jinit_JcValidationStoreFrontStatisticsView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcStoreFrontStatisticsComponent', jinit_JcStoreFrontStatisticsComponent, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_ValidationStoreFrontStatisticsView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcValidationStoreFrontStatisticsView', i, jm_isValid, [],
    [nop,
        try([
            local(l_valid, true),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_ValidationStoreFrontStatisticsView), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcValidationStoreFrontStatisticsView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Never"])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_ValidationStoreFrontStatisticsView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcValidationStoreFrontStatisticsView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcValidationStoreFrontStatisticsView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcValidationStoreFrontStatisticsView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcStoreFrontStatisticsComponent', jm_getTransformInfoInterface, []))]).

