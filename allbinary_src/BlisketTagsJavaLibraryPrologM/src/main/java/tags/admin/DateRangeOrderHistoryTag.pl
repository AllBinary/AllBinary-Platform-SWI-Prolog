% Generated Code Do Not Modify

jclass('JcDateRangeOrderHistoryTag', 'JcStoreValidationTransformTag', [], [f_logUtil_DateRangeOrderHistoryTag = null, f_status = null], [], 'tags.admin', class).

jmethod('JcDateRangeOrderHistoryTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcDateRangeOrderHistoryTag', s, jnew, [],
    [ret(alloc('JcDateRangeOrderHistoryTag', jinit_JcDateRangeOrderHistoryTag, [], false))]).

jmethod('JcDateRangeOrderHistoryTag', i, jinit_JcDateRangeOrderHistoryTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, [])),
        set(fld(this, f_logUtil_DateRangeOrderHistoryTag), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcDateRangeOrderHistoryTag', i, jm_setStatus, [l_value],
    [nop,
        set(fld(this, f_status), l_value)]).

    
jmethod('JcDateRangeOrderHistoryTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                do(send(fld(this, f_logUtil_DateRangeOrderHistoryTag), jm_putF, ["Tag Start", this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
            do(send(this, jm_setName, ["Range Order History View"])),
            do(send(this, jm_setObjectFile, ["views.admin.orderhistory.DateRangeOrderHistoryView"])),
            if(ne(send(this, jm_getCommand, []), null), [
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'VIEW')]), 0), [], [
                    throw(new('JcException', [cat(str("No Such View Command: "), str(send(this, jm_getCommand, [])))]))]),
                ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], []),
            throw(new('JcException', ["Command Null"]))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

