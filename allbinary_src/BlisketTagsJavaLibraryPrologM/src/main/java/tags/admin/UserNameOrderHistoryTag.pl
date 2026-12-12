% Generated Code Do Not Modify

jclass('JcUserNameOrderHistoryTag', 'JcStoreValidationTransformTag', [], [f_status = null], [], 'tags.admin', class).

jmethod('JcUserNameOrderHistoryTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcUserNameOrderHistoryTag', s, jnew, [],
    [ret(alloc('JcUserNameOrderHistoryTag', jinit_JcUserNameOrderHistoryTag, [], false))]).

jmethod('JcUserNameOrderHistoryTag', i, jinit_JcUserNameOrderHistoryTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, []))]).

    
jmethod('JcUserNameOrderHistoryTag', i, jm_setStatus, [l_value],
    [nop,
        set(fld(this, f_status), l_value)]).

    
jmethod('JcUserNameOrderHistoryTag', i, jm_doStartTag, [],
    [nop,
        try([
            do(send(this, jm_setName, ["Range Order History View"])),
            do(send(this, jm_setObjectFile, ["views.admin.orderhistory.UserNameOrderHistoryView"])),
            if(ne(send(this, jm_getCommand, []), null), [
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'VIEW')]), 0), [], [
                    throw(new('JcException', [cat(str("No Such View Command: "), str(send(this, jm_getCommand, [])))]))]),
                ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], []),
            throw(new('JcException', ["Command Null"]))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

