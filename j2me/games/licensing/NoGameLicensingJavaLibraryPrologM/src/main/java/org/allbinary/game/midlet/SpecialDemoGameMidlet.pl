% Generated Code Do Not Modify

jclass('JcSpecialDemoGameMidlet', 'JcDemoGameMidlet', [], [], [], 'org.allbinary.game.midlet', class).

jmethod('JcSpecialDemoGameMidlet', s, jclinit, [],
    [nop,
        do(scall('JcDemoGameMidlet', jclinit, []))]).

    
jmethod('JcSpecialDemoGameMidlet', s, jnew, [l_clientInformationFactory, l_licenseLoadingType, l_demoSetupFactory, l_licenseCheckRunnableFactory],
    [ret(alloc('JcSpecialDemoGameMidlet', jinit_JcSpecialDemoGameMidlet, [l_clientInformationFactory, l_licenseLoadingType, l_demoSetupFactory, l_licenseCheckRunnableFactory], false))]).

jmethod('JcSpecialDemoGameMidlet', i, jinit_JcSpecialDemoGameMidlet, [l_clientInformationFactory, l_licenseLoadingType, l_demoSetupFactory, l_licenseCheckRunnableFactory],
    [nop,
        do(nv(this, 'JcDemoGameMidlet', jinit_JcDemoGameMidlet, [l_clientInformationFactory]))]).

    
jmethod('JcSpecialDemoGameMidlet', i, jm_initView, [],
    [nop]).

    
jmethod('JcSpecialDemoGameMidlet', i, jm_preInit, [],
    [nop,
        do(send(new('JcLicenseServerInitFileUtil', []), jm_init, []))]).

