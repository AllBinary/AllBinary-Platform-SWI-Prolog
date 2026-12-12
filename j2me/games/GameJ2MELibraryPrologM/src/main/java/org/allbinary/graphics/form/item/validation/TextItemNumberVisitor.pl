% Generated Code Do Not Modify

jclass('JcTextItemNumberVisitor', 'JcVisitor', [], [f_logUtil = null], [], 'org.allbinary.graphics.form.item.validation', class).

jmethod('JcTextItemNumberVisitor', s, jclinit, [],
    [nop,
        do(scall('JcVisitor', jclinit, []))]).

    
jmethod('JcTextItemNumberVisitor', s, jnew, [],
    [ret(alloc('JcTextItemNumberVisitor', jinit_JcTextItemNumberVisitor, [], false))]).

jmethod('JcTextItemNumberVisitor', i, jinit_JcTextItemNumberVisitor, [],
    [nop,
        do(nv(this, 'JcVisitor', jinit_JcVisitor, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTextItemNumberVisitor', i, jm_visit, [l_anyType],
    [nop,
        local(l_value, l_anyType),
        if(cmp(lt, send(l_value, jm_length, []), 2), [
            local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
            if(send(l_stringValidationUtil, jm_isNumber, [l_value]), [
                ret(fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE))], [
                try([
                    do(send(scall('JcTextNotificationUtil', jm_getInstance, []), jm_fireError, ["Numbers Only"]))], [c(['JcException'], l_e, [
                    local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                    do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_VISIT), l_e]))])], none),
                ret(fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE))])], [
            ret(fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE))])]).

