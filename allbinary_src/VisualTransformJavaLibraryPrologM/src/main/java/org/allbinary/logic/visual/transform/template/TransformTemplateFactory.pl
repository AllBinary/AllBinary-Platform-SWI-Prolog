% Generated Code Do Not Modify

jclass('JcTransformTemplateFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.visual.transform.template', class).

jmethod('JcTransformTemplateFactory', s, jclinit, [],
    [nop,
        set(sf('JcTransformTemplateFactory', 'instance'), new('JcTransformTemplateFactory', []))]).

    
jmethod('JcTransformTemplateFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformTemplateFactory', 'instance'))]).

    
jmethod('JcTransformTemplateFactory', s, jnew, [],
    [ret(alloc('JcTransformTemplateFactory', jinit_JcTransformTemplateFactory, [], false))]).

jmethod('JcTransformTemplateFactory', i, jinit_JcTransformTemplateFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTransformTemplateFactory', i, jm_getInstance, [l_abeClientInformation, l_templateName, l_propertiesHashMap, l_pageContext],
    [nop,
        try([
            local(l_transformInfoEntity, scall('JcTransformInfoEntityBuilder', jm_getInstance, [])),
            local(l_transformInfoInterface, send(l_transformInfoEntity, jm_get, [l_templateName, l_propertiesHashMap, l_pageContext])),
            ret(send(scall('JcTransformInfoObjectFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, l_transformInfoInterface]))], [c(['JcException'], l_e, [
            local(l_error, "Failed To Get Instance"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [cat(str(cat(str(l_error), str(l_templateName))), str("->TemplateFactory")), this, "getInstance(viewName, HashMap, PageContext)", l_e]))], []),
            throw(l_e)])], none)]).

