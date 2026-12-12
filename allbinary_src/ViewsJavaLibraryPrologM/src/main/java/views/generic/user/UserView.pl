% Generated Code Do Not Modify

jclass('JcUserView', 'JcHttpStoreComponentView', [], [f_logUtil_UserView = null, f_user = null], [], 'views.generic.user', class).

jmethod('JcUserView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcUserView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcUserView', jinit_JcUserView, [l_transformInfoInterface], false))]).

jmethod('JcUserView', i, jinit_JcUserView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_UserView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcUserView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [new('JcUserDomNode', [fld(this, f_user)])]))]).

    
jmethod('JcUserView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_UserView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

