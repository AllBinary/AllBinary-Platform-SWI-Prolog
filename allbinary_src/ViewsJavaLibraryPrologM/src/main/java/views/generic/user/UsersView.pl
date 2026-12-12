% Generated Code Do Not Modify

jclass('JcUsersView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_UsersView = null, f_userVector = null], [], 'views.generic.user', class).

jmethod('JcUsersView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcUsersView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcUsersView', jinit_JcUsersView, [l_transformInfoInterface], false))]).

jmethod('JcUsersView', i, jinit_JcUsersView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_UsersView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcUsersView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_usersNode, send(l_document, jm_createElement, [sf('JcUsersData', 'NAME')])),
            local(l_size, send(fld(this, f_userVector), jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_userInterface, send(fld(this, f_userVector), jm_get, [l_index])),
                if(ne(l_userInterface, null), [
                    local(l_node, send(new('JcUserDomNode', [l_userInterface]), jm_toXmlNode, [l_document])),
                    do(send(l_usersNode, jm_appendChild, [l_node]))], [
                    do(send(fld(this, f_logUtil_UsersView), jm_putF, ["UserHelper", this, "toXmlNode"]))])]),
            ret(l_usersNode)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_UsersView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcUsersView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcUsersView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_UsersView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

