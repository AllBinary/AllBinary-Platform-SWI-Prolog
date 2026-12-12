% Generated Code Do Not Modify

jclass('JcPaymentTag', 'JcStoreValidationTransformTag', [], [], [], 'tags.generic.payment', class).

jmethod('JcPaymentTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcPaymentTag', s, jnew, [],
    [ret(alloc('JcPaymentTag', jinit_JcPaymentTag, [], false))]).

jmethod('JcPaymentTag', i, jinit_JcPaymentTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, []))]).

    
jmethod('JcPaymentTag', i, jm_doStartTag, [],
    [nop,
        try([
            do(send(this, jm_setName, ["Basic Payment View"])),
            do(send(this, jm_setObjectFile, ["views.generic.payment.ValidationView"])),
            if(ne(send(this, jm_getCommand, []), null), [
                if(or(or(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcPaymentData', 'VIEW')]), 0), eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcPaymentData', 'CHANGE')]), 0)), eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcPaymentData', 'ADDNEW')]), 0)), [], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_INSERT)]), 0), [], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_DELETE)]), 0), [
                    ret(fld(this, f_EVAL_BODY_INCLUDE))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcPaymentData', 'SELECT')]), 0), [
                    ret(fld(this, f_EVAL_BODY_INCLUDE))], [
                    throw(new('JcException', [cat(str("No Such View Command: "), str(send(this, jm_getCommand, [])))]))])])])]),
                ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], []),
            throw(new('JcException', ["Command Null"]))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

