% Generated Code Do Not Modify

jclass('JcGamePersistanceSingleton', 'JcKeyValuePersistance', [], [], ['GAME_PERSISTANCE' = null], 'org.allbinary.game.configuration.persistance', class).

jmethod('JcGamePersistanceSingleton', s, jclinit, [],
    [nop,
        do(scall('JcKeyValuePersistance', jclinit, [])),
        set(sf('JcGamePersistanceSingleton', 'GAME_PERSISTANCE'), new('JcGamePersistanceSingleton', []))]).

    
jmethod('JcGamePersistanceSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGamePersistanceSingleton', 'GAME_PERSISTANCE'))]).

    
jmethod('JcGamePersistanceSingleton', s, jnew, [],
    [ret(alloc('JcGamePersistanceSingleton', jinit_JcGamePersistanceSingleton, [], false))]).

jmethod('JcGamePersistanceSingleton', i, jinit_JcGamePersistanceSingleton, [],
    [nop,
        do(nv(this, 'JcKeyValuePersistance', jinit_JcKeyValuePersistance, [fld(scall('JcGamePersistanceStrings', jm_getInstance, []), f_SAVED_GAME_RECORD_ID)]))]).

