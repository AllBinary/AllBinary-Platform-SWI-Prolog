% Generated Code Do Not Modify

jclass('JcPreviewGeneratorStoreFrontContextView', 'JcGeneratorStoreFrontContextView', [], [f_logUtil_PreviewGeneratorStoreFrontContextView = null], [], 'views.business.context.modules.storefront.generator', class).

jmethod('JcPreviewGeneratorStoreFrontContextView', s, jclinit, [],
    [nop,
        do(scall('JcGeneratorStoreFrontContextView', jclinit, []))]).

    
jmethod('JcPreviewGeneratorStoreFrontContextView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcPreviewGeneratorStoreFrontContextView', jinit_JcPreviewGeneratorStoreFrontContextView, [l_transformInfoInterface], false))]).

jmethod('JcPreviewGeneratorStoreFrontContextView', i, jinit_JcPreviewGeneratorStoreFrontContextView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcGeneratorStoreFrontContextView', jinit_JcGeneratorStoreFrontContextView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_PreviewGeneratorStoreFrontContextView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcPreviewGeneratorStoreFrontContextView', i, jm_view, [],
    [nop,
        try([
            local(l_httpTransformInfoInterface, send(this, jm_getTransformInfoInterface, [])),
            do(send(send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_PARTIAL), cat(str(fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)), str(fld(scall('JcTransformInfosData', jm_getInstance, []), f_PREVIEW)))])),
            ret(send(this, jm_view, [fld(scall('JcTransformInfosData', jm_getInstance, []), f_PREVIEW)]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_PreviewGeneratorStoreFrontContextView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

