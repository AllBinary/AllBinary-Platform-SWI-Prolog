% Generated Code Do Not Modify

jclass('JcStoreEmailInfo', 'JcBasicEmailInfo', [], [f_logUtil_StoreEmailInfo = null, f_storeFrontInterface = null], [], 'org.allbinary.logic.communication.smtp.info', class).

jmethod('JcStoreEmailInfo', s, jclinit, [],
    [nop,
        do(scall('JcBasicEmailInfo', jclinit, []))]).

    
jmethod('JcStoreEmailInfo', s, jnew, [l_storeFrontInterface, l_subject, l_textBody],
    [ret(alloc('JcStoreEmailInfo', jinit_JcStoreEmailInfo, [l_storeFrontInterface, l_subject, l_textBody], false))]).

jmethod('JcStoreEmailInfo', i, jinit_JcStoreEmailInfo, [l_storeFrontInterface, l_subject, l_textBody],
    [nop,
        do(nv(this, 'JcBasicEmailInfo', jinit_JcBasicEmailInfo, [l_subject, l_textBody])),
        set(fld(this, f_logUtil_StoreEmailInfo), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil_StoreEmailInfo), jm_putF, [fld(l_commonStrings, f_START), this, fld(l_commonStrings, f_CONSTRUCTOR)]))], []),
        set(fld(this, f_storeFrontInterface), l_storeFrontInterface),
        do(send(this, jm_init, []))]).

    
jmethod('JcStoreEmailInfo', i, jm_init, [],
    [nop,
        local(l_contextConfigurationInterface, send(fld(this, f_storeFrontInterface), jm_getContextConfigurationInterface, [])),
        local(l_emailServerConfigurationInterface, send(l_contextConfigurationInterface, jm_getEmailServerConfigurationInterface, [])),
        do(send(this, jm_setEmailServerConfigurationInterface, [l_emailServerConfigurationInterface]))]).

