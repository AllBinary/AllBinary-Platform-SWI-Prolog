% Generated Code Do Not Modify

jclass('JcGenericProfileActionData', 'JObject', [], [], ['NAME' = null, 'SCRIPT' = null], 'org.allbinary.input.automation.module.generic.configuration.profile.actions', class).

jmethod('JcGenericProfileActionData', s, jclinit, [],
    [nop,
        set(sf('JcGenericProfileActionData', 'NAME'), "GENERIC_CONFIGURATION_PROFILE_ACTION_NAME"),
        set(sf('JcGenericProfileActionData', 'SCRIPT'), "GENERIC_CONFIGURATION_PROFILE_ACTION_SCRIPT")]).

    
jmethod('JcGenericProfileActionData', s, jnew, [],
    [ret(alloc('JcGenericProfileActionData', jinit_JcGenericProfileActionData, [], false))]).

jmethod('JcGenericProfileActionData', i, jinit_JcGenericProfileActionData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

