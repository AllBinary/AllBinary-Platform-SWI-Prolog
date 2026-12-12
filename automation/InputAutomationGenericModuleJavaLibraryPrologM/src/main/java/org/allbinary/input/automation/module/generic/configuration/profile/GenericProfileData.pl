% Generated Code Do Not Modify

jclass('JcGenericProfileData', 'JObject', [], [], ['NAME' = null], 'org.allbinary.input.automation.module.generic.configuration.profile', class).

jmethod('JcGenericProfileData', s, jclinit, [],
    [nop,
        set(sf('JcGenericProfileData', 'NAME'), "GENERIC_PROFILE_NAME")]).

    
jmethod('JcGenericProfileData', s, jnew, [],
    [ret(alloc('JcGenericProfileData', jinit_JcGenericProfileData, [], false))]).

jmethod('JcGenericProfileData', i, jinit_JcGenericProfileData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

