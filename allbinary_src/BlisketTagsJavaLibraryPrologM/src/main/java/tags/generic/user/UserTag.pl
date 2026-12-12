% Generated Code Do Not Modify

jclass('JcUserTag', 'JcStoreValidationTransformTag', [], [f_role = null], [], 'tags.generic.user', class).

jmethod('JcUserTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcUserTag', s, jnew, [],
    [ret(alloc('JcUserTag', jinit_JcUserTag, [], false))]).

jmethod('JcUserTag', i, jinit_JcUserTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, []))]).

    
jmethod('JcUserTag', i, jm_setRole, [l_value],
    [nop,
        set(fld(this, f_role), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [sf('JcUserRoleData', 'NAME'), fld(this, f_role)]))]).

    
jmethod('JcUserTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(ne(send(this, jm_getCommand, []), null), [
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [cat(str(sf('JcGLOBALS2', 'EDIT')), str(sf('JcGLOBALS2', 'EDIT')))]), 0), [
                    do(send(this, jm_setName, ["Edit Session Validation User View - i.e. User Profile Edit"])),
                    do(send(this, jm_setObjectFile, ["views.generic.user.EditValidationView"]))], []),
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'NEW')]), 0), [
                    do(send(this, jm_setName, ["New User View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.user.NewUserView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_INSERT)]), 0), [
                    do(send(this, jm_setName, ["Add Validation User View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.user.AddValidationUserView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'VIEW')]), 0), [
                    do(send(this, jm_setName, ["Validation User View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.user.ViewValidationUserView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'EDIT')]), 0), [
                    do(send(this, jm_setName, ["Validation User View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.user.EditValidationUserView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_UPDATE)]), 0), [
                    do(send(this, jm_setName, ["Update Validation User View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.user.UpdateValidationUserView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_DELETE)]), 0), [
                    do(send(this, jm_setName, ["Delete Validation User View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.user.DeleteValidationUserView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'BACKUP')]), 0), [
                    throw(new('JcException', ["View not implemented"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'RESTORE')]), 0), [
                    throw(new('JcException', ["View not implemented"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_DROP)]), 0), [
                    throw(new('JcException', ["View not implemented"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_CREATE)]), 0), [
                    throw(new('JcException', ["View not implemented"]))], [
                    throw(new('JcException', [cat(str("No Such View Command: "), str(send(this, jm_getCommand, [])))]))])])])])])])])])])]),
                ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], []),
            throw(new('JcException', ["Command Null"]))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

