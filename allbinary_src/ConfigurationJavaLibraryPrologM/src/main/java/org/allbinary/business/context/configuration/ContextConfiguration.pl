% Generated Code Do Not Modify

jclass('JcContextConfiguration', 'JObject', ['JcContextConfigurationInterface'], [f_logUtil = null, f_commonStrings = null, f_emailServerConfigurationInterface = null], [], 'org.allbinary.business.context.configuration', class).

jmethod('JcContextConfiguration', s, jclinit, [],
    [nop]).

    
jmethod('JcContextConfiguration', s, jnew, [],
    [ret(alloc('JcContextConfiguration', jinit_JcContextConfiguration, [], false))]).

jmethod('JcContextConfiguration', i, jinit_JcContextConfiguration, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "ContextConfiguration"])),
        do(send(this, jm_setEmailServerConfigurationInterface, [new('JcEmailServerConfiguration', [])]))]).

    
jmethod('JcContextConfiguration', s, jnew, [l_hashMap],
    [ret(alloc('JcContextConfiguration', jinit_JcContextConfiguration, [l_hashMap], false))]).

jmethod('JcContextConfiguration', i, jinit_JcContextConfiguration, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "ContextConfiguration(HashMap)"])),
        do(send(this, jm_setEmailServerConfigurationInterface, [new('JcEmailServerConfiguration', [l_hashMap])]))]).

    
jmethod('JcContextConfiguration', i, jm_getEmailServerConfigurationInterface, [],
    [nop,
        ret(fld(this, f_emailServerConfigurationInterface))]).

    
jmethod('JcContextConfiguration', i, jm_setEmailServerConfigurationInterface, [l_emailServerConfigurationInterface],
    [nop,
        set(fld(this, f_emailServerConfigurationInterface), l_emailServerConfigurationInterface)]).

