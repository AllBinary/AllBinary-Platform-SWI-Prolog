% Generated Code Do Not Modify

jclass('JcBasicEmailInfo', 'JObject', [], [f_logUtil = null, f_subject = null, f_textBody = null, f_emailServerConfigurationInterface = null], [], 'org.allbinary.logic.communication.smtp.info', class).

jmethod('JcBasicEmailInfo', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicEmailInfo', s, jnew, [l_subject, l_textBody],
    [ret(alloc('JcBasicEmailInfo', jinit_JcBasicEmailInfo, [l_subject, l_textBody], false))]).

jmethod('JcBasicEmailInfo', i, jinit_JcBasicEmailInfo, [l_subject, l_textBody],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_START), this, fld(l_commonStrings, f_CONSTRUCTOR)]))], []),
        set(fld(this, f_subject), l_subject),
        set(fld(this, f_textBody), l_textBody)]).

    
jmethod('JcBasicEmailInfo', i, jm_getSubject, [],
    [nop,
        ret(fld(this, f_subject))]).

    
jmethod('JcBasicEmailInfo', i, jm_getTextBody, [],
    [nop,
        ret(fld(this, f_textBody))]).

    
jmethod('JcBasicEmailInfo', i, jm_getEmailServerConfigurationInterface, [],
    [nop,
        ret(fld(this, f_emailServerConfigurationInterface))]).

    
jmethod('JcBasicEmailInfo', i, jm_setEmailServerConfigurationInterface, [l_emailServerConfigurationInterface],
    [nop,
        set(fld(this, f_emailServerConfigurationInterface), l_emailServerConfigurationInterface)]).

    
jmethod('JcBasicEmailInfo', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getEmailServerConfigurationInterface, []), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, [jesc("Subject: \\n")])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getSubject, [])])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nText Body: \\n")])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getTextBody, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcBasicEmailInfo', i, jm_init, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

