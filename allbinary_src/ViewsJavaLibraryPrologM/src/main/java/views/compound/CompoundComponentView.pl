% Generated Code Do Not Modify

jclass('JcCompoundComponentView', 'JcHttpStoreComponentView', [], [f_logUtil_CompoundComponentView = null], [], 'views.compound', class).

jmethod('JcCompoundComponentView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcCompoundComponentView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcCompoundComponentView', jinit_JcCompoundComponentView, [l_transformInfoInterface], false))]).

jmethod('JcCompoundComponentView', i, jinit_JcCompoundComponentView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_CompoundComponentView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCompoundComponentView', i, jm_view, [],
    [nop,
        try([
            local(l_success, scall('JcXmlDocumentHelper', jm_toString, [send(this, jm_getDoc, [])])),
            local(l_result, send(new('JcCompoundTransform', [send(this, jm_getTransformInfoInterface, [])]), jm_translate, [l_success])),
            ret(l_result)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_CompoundComponentView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

