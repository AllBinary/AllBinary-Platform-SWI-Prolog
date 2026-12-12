% Generated Code Do Not Modify

jclass('JcLicensedDemoSetupFactory', 'JObject', [], [], [], 'org.allbinary.game.midlet', class).

jmethod('JcLicensedDemoSetupFactory', s, jclinit, [],
    [nop]).

jmethod('JcLicensedDemoSetupFactory', s, jnew, [],
    [ret(alloc('JcLicensedDemoSetupFactory', jinit_JcLicensedDemoSetupFactory, [], false))]).

jmethod('JcLicensedDemoSetupFactory', i, jinit_JcLicensedDemoSetupFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLicensedDemoSetupFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcDemoSetup', []))]).

