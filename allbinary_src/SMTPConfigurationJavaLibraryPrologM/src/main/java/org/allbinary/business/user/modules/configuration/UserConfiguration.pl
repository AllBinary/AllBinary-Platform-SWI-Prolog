% Generated Code Do Not Modify

jclass('JcUserConfiguration', 'JObject', ['JcUserConfigurationInterface'], [f_userEmailConfigurationInterface = null, f_timeCreated = null, f_timeLastModified = null], [], 'org.allbinary.business.user.modules.configuration', class).

jmethod('JcUserConfiguration', s, jclinit, [],
    [nop]).

    
jmethod('JcUserConfiguration', s, jnew, [],
    [ret(alloc('JcUserConfiguration', jinit_JcUserConfiguration, [], false))]).

jmethod('JcUserConfiguration', i, jinit_JcUserConfiguration, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_userEmailConfigurationInterface), new('JcUserEmailConfiguration', [])),
        set(fld(this, f_timeCreated), new('JcTimeCreated', [0])),
        set(fld(this, f_timeLastModified), new('JcTimeLastModified', [0]))]).

    
jmethod('JcUserConfiguration', s, jnew, [l_hashMap],
    [ret(alloc('JcUserConfiguration', jinit_JcUserConfiguration, [l_hashMap], false))]).

jmethod('JcUserConfiguration', i, jinit_JcUserConfiguration, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_userEmailConfigurationInterface), new('JcUserEmailConfiguration', [l_hashMap])),
        set(fld(this, f_timeCreated), new('JcTimeCreated', [send(l_hashMap, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)])])),
        set(fld(this, f_timeLastModified), new('JcTimeLastModified', [send(l_hashMap, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)])]))]).

    
jmethod('JcUserConfiguration', i, jm_getUserEmailConfigurationInterface, [],
    [nop,
        ret(fld(this, f_userEmailConfigurationInterface))]).

    
jmethod('JcUserConfiguration', i, jm_setUserEmailConfigurationInterface, [l_userEmailConfigurationInterface],
    [nop,
        set(fld(this, f_userEmailConfigurationInterface), l_userEmailConfigurationInterface)]).

    
jmethod('JcUserConfiguration', i, jm_getTimeCreated, [],
    [nop,
        ret(fld(this, f_timeCreated))]).

    
jmethod('JcUserConfiguration', i, jm_getTimeLastModified, [],
    [nop,
        ret(fld(this, f_timeLastModified))]).

    
jmethod('JcUserConfiguration', i, jm_setTimeCreated, [l_timeCreated],
    [nop,
        set(fld(this, f_timeCreated), l_timeCreated)]).

    
jmethod('JcUserConfiguration', i, jm_setTimeLastModified, [l_timeLastModified],
    [nop,
        set(fld(this, f_timeLastModified), l_timeLastModified)]).

