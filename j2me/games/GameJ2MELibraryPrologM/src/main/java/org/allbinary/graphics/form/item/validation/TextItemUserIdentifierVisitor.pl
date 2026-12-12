% Generated Code Do Not Modify

jclass('JcTextItemUserIdentifierVisitor', 'JcVisitor', [], [f_logUtil = null], [], 'org.allbinary.graphics.form.item.validation', class).

jmethod('JcTextItemUserIdentifierVisitor', s, jclinit, [],
    [nop,
        do(scall('JcVisitor', jclinit, []))]).

    
jmethod('JcTextItemUserIdentifierVisitor', s, jnew, [],
    [ret(alloc('JcTextItemUserIdentifierVisitor', jinit_JcTextItemUserIdentifierVisitor, [], false))]).

jmethod('JcTextItemUserIdentifierVisitor', i, jinit_JcTextItemUserIdentifierVisitor, [],
    [nop,
        do(nv(this, 'JcVisitor', jinit_JcVisitor, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTextItemUserIdentifierVisitor', i, jm_visit, [l_anyType],
    [nop,
        local(l_value, l_anyType),
        if(cmp(lt, send(l_value, jm_length, []), 2), [
            local(l_charValue, send(l_value, jm_charAt, [0])),
            local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
            if(send(l_stringValidationUtil, jm_isNumber, [l_value]), [
                ret(fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE))], [
                if(sendh(this, jm_isLetter, [l_charValue], ['C']), [
                ret(fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE))], [
                try([
                    do(send(scall('JcTextNotificationUtil', jm_getInstance, []), jm_fireError, ["Only Letters & Numbers Allowed"]))], [c(['JcException'], l_e, [
                    local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                    do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_VISIT), l_e]))])], none),
                ret(fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE))])])], [
            ret(fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE))])]).

    
jmethod('JcTextItemUserIdentifierVisitor', i, jm_isLetter, [l_charValue],
    [nop,
        local(l_value, conv(i, l_charValue)),
        ret(or(and(cmp(gt, l_value, 64), cmp(lt, l_value, 91)), and(cmp(gt, l_value, 96), cmp(lt, l_value, 123))))]).

