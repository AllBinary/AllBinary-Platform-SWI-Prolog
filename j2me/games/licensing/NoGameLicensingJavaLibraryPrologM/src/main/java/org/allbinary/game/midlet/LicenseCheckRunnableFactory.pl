% Generated Code Do Not Modify

jclass('JcLicenseCheckRunnableFactory', 'JObject', [], [], [], 'org.allbinary.game.midlet', class).

jmethod('JcLicenseCheckRunnableFactory', s, jclinit, [],
    [nop]).

jmethod('JcLicenseCheckRunnableFactory', s, jnew, [],
    [ret(alloc('JcLicenseCheckRunnableFactory', jinit_JcLicenseCheckRunnableFactory, [], false))]).

jmethod('JcLicenseCheckRunnableFactory', i, jinit_JcLicenseCheckRunnableFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLicenseCheckRunnableFactory', i, jm_getInstance, [l_specialDemoGameMidlet],
    [nop,
        ret(scall('JcNullABRunnable', jm_getInstance, []))]).

