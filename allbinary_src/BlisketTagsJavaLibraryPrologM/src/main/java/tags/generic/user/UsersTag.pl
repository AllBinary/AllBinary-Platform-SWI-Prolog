% Generated Code Do Not Modify

jclass('JcUsersTag', 'JcStoreValidationTransformTag', [], [f_role = null], [], 'tags.generic.user', class).

jmethod('JcUsersTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcUsersTag', s, jnew, [],
    [ret(alloc('JcUsersTag', jinit_JcUsersTag, [], false))]).

jmethod('JcUsersTag', i, jinit_JcUsersTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, []))]).

    
jmethod('JcUsersTag', i, jm_setRole, [l_value],
    [nop,
        set(fld(this, f_role), l_value)]).

    
jmethod('JcUsersTag', i, jm_doStartTag, [],
    [nop,
        try([
            do(send(this, jm_setName, ["Generic Users View"])),
            do(send(this, jm_setObjectFile, ["views.generic.user.UsersValidationView"])),
            if(ne(send(this, jm_getCommand, []), null), [
                do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [sf('JcUserRoleData', 'NAME'), fld(this, f_role)])),
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'VIEW')]), 0), [], [
                    throw(new('JcException', [cat(str("No Such View Command: "), str(send(this, jm_getCommand, [])))]))]),
                ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], []),
            throw(new('JcException', ["Command Null"]))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

