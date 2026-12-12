% Generated Code Do Not Modify

jclass('JcGamePersistanceStrings', 'JObject', [], [f_SAVED_GAME_RECORD_ID = null, f_SAVED_GAME_CONFIGURATION_RECORD_ID = null, f_DEFAULT_INPUT_MAPPING_RECORD_ID = null, f_SAVED_INPUT_CONFIGURATION_RECORD_ID = null], ['instance' = null], 'org.allbinary.game.configuration.persistance', class).

jmethod('JcGamePersistanceStrings', s, jclinit, [],
    [nop,
        set(sf('JcGamePersistanceStrings', 'instance'), new('JcGamePersistanceStrings', []))]).

jmethod('JcGamePersistanceStrings', s, jnew, [],
    [ret(alloc('JcGamePersistanceStrings', jinit_JcGamePersistanceStrings, [], false))]).

jmethod('JcGamePersistanceStrings', i, jinit_JcGamePersistanceStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_SAVED_GAME_RECORD_ID), "_SG"),
        set(fld(this, f_SAVED_GAME_CONFIGURATION_RECORD_ID), "_SGC"),
        set(fld(this, f_DEFAULT_INPUT_MAPPING_RECORD_ID), "_DIM"),
        set(fld(this, f_SAVED_INPUT_CONFIGURATION_RECORD_ID), "_SIC")]).

    
jmethod('JcGamePersistanceStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGamePersistanceStrings', 'instance'))]).

