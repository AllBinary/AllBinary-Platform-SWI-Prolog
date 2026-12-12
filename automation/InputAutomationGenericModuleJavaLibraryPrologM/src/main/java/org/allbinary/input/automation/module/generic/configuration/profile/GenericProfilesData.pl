% Generated Code Do Not Modify

jclass('JcGenericProfilesData', 'JObject', [], [], ['NAME' = null], 'org.allbinary.input.automation.module.generic.configuration.profile', class).

jmethod('JcGenericProfilesData', s, jclinit, [],
    [nop,
        set(sf('JcGenericProfilesData', 'NAME'), "GENERIC_PROFILES_NAME")]).

    
jmethod('JcGenericProfilesData', s, jnew, [],
    [ret(alloc('JcGenericProfilesData', jinit_JcGenericProfilesData, [], false))]).

jmethod('JcGenericProfilesData', i, jinit_JcGenericProfilesData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

