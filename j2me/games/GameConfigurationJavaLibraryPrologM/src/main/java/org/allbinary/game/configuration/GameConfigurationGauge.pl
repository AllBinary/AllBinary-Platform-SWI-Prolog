% Generated Code Do Not Modify

jclass('JcGameConfigurationGauge', 'JcGauge', [], [], [], 'org.allbinary.game.configuration', class).

jmethod('JcGameConfigurationGauge', s, jclinit, [],
    [nop,
        do(scall('JcGauge', jclinit, []))]).

    
jmethod('JcGameConfigurationGauge', s, jnew, [l_gameConfiguration],
    [ret(alloc('JcGameConfigurationGauge', jinit_JcGameConfigurationGauge, [l_gameConfiguration], false))]).

jmethod('JcGameConfigurationGauge', i, jinit_JcGameConfigurationGauge, [l_gameConfiguration],
    [nop,
        do(nv(this, 'JcGauge', jinit_JcGauge, [send(l_gameConfiguration, jm_getName, []), send(send(l_gameConfiguration, jm_isModifiable, []), jm_booleanValue, []), bin(i, sub, send(send(l_gameConfiguration, jm_getMaxValue, []), jm_intValue, []), send(send(l_gameConfiguration, jm_getMinValue, []), jm_intValue, [])), bin(i, sub, send(send(l_gameConfiguration, jm_getValue, []), jm_intValue, []), send(send(l_gameConfiguration, jm_getMinValue, []), jm_intValue, []))]))]).

