% Generated Code Do Not Modify

jclass('JcGameConfigurationPersistanceSingleton', 'JcKeyValuePersistance', [], [], ['GAME_PERSISTANCE' = null], 'org.allbinary.game.configuration.persistance', class).

jmethod('JcGameConfigurationPersistanceSingleton', s, jclinit, [],
    [nop,
        do(scall('JcKeyValuePersistance', jclinit, [])),
        set(sf('JcGameConfigurationPersistanceSingleton', 'GAME_PERSISTANCE'), new('JcGameConfigurationPersistanceSingleton', []))]).

    
jmethod('JcGameConfigurationPersistanceSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameConfigurationPersistanceSingleton', 'GAME_PERSISTANCE'))]).

    
jmethod('JcGameConfigurationPersistanceSingleton', s, jnew, [],
    [ret(alloc('JcGameConfigurationPersistanceSingleton', jinit_JcGameConfigurationPersistanceSingleton, [], false))]).

jmethod('JcGameConfigurationPersistanceSingleton', i, jinit_JcGameConfigurationPersistanceSingleton, [],
    [nop,
        do(nv(this, 'JcKeyValuePersistance', jinit_JcKeyValuePersistance, [fld(scall('JcGamePersistanceStrings', jm_getInstance, []), f_SAVED_GAME_CONFIGURATION_RECORD_ID)]))]).

