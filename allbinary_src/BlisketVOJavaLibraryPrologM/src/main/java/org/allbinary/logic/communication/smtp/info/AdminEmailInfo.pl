% Generated Code Do Not Modify

jclass('JcAdminEmailInfo', 'JcBasicEmailInfo', [], [f_logUtil_AdminEmailInfo = null], [], 'org.allbinary.logic.communication.smtp.info', class).

jmethod('JcAdminEmailInfo', s, jclinit, [],
    [nop,
        do(scall('JcBasicEmailInfo', jclinit, []))]).

    
jmethod('JcAdminEmailInfo', s, jnew, [l_subject, l_textBody],
    [ret(alloc('JcAdminEmailInfo', jinit_JcAdminEmailInfo, [l_subject, l_textBody], false))]).

jmethod('JcAdminEmailInfo', i, jinit_JcAdminEmailInfo, [l_subject, l_textBody],
    [nop,
        do(nv(this, 'JcBasicEmailInfo', jinit_JcBasicEmailInfo, [l_subject, l_textBody])),
        set(fld(this, f_logUtil_AdminEmailInfo), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil_AdminEmailInfo), jm_putF, [fld(l_commonStrings, f_START), this, fld(l_commonStrings, f_CONSTRUCTOR)]))], []),
        do(send(this, jm_init, []))]).

    
jmethod('JcAdminEmailInfo', i, jm_init, [],
    [nop,
        local(l_adminConfigurationInterface, new('JcAdminConfiguration', [])),
        local(l_contextConfigurationInterface, send(l_adminConfigurationInterface, jm_getContextConfigurationInterface, [])),
        local(l_emailServerConfigurationInterface, send(l_contextConfigurationInterface, jm_getEmailServerConfigurationInterface, [])),
        do(send(this, jm_setEmailServerConfigurationInterface, [l_emailServerConfigurationInterface]))]).

