% Generated Code Do Not Modify

jclass('JcLicenseStupidTimerFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.time', class).

jmethod('JcLicenseStupidTimerFactory', s, jclinit, [],
    [nop,
        set(sf('JcLicenseStupidTimerFactory', 'instance'), new('JcStupidTimer', []))]).

jmethod('JcLicenseStupidTimerFactory', s, jnew, [],
    [ret(alloc('JcLicenseStupidTimerFactory', jinit_JcLicenseStupidTimerFactory, [], false))]).

jmethod('JcLicenseStupidTimerFactory', i, jinit_JcLicenseStupidTimerFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLicenseStupidTimerFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLicenseStupidTimerFactory', 'instance'))]).

