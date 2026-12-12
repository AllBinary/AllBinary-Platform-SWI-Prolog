% Generated Code Do Not Modify

jclass('JcPersistanceStrings', 'JObject', [], [f_SAVING = null, f_NUMBER_OF_RECORDS = null, f_LOADING_ID = null, f_LOAD_ALL = null, f_DELETING_WITH_ID = null, f_CLOSING_RECORDSTORE = null, f_NOT_SAVING = null, f_ERROR_LOADING = null, f_ERROR_LOADING_ID = null, f_ID = null, f_GAME_ACTION_INPUT = null], ['instance' = null], 'org.allbinary.game.configuration.persistance', class).

jmethod('JcPersistanceStrings', s, jclinit, [],
    [nop,
        set(sf('JcPersistanceStrings', 'instance'), new('JcPersistanceStrings', []))]).

jmethod('JcPersistanceStrings', s, jnew, [],
    [ret(alloc('JcPersistanceStrings', jinit_JcPersistanceStrings, [], false))]).

jmethod('JcPersistanceStrings', i, jinit_JcPersistanceStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_SAVING), "Saving: "),
        set(fld(this, f_NUMBER_OF_RECORDS), "Number of records: "),
        set(fld(this, f_LOADING_ID), "Loading data with id: "),
        set(fld(this, f_LOAD_ALL), "loadAll"),
        set(fld(this, f_DELETING_WITH_ID), "Deleting data with id: "),
        set(fld(this, f_CLOSING_RECORDSTORE), "Closing RecordStore"),
        set(fld(this, f_NOT_SAVING), "Not Saving: "),
        set(fld(this, f_ERROR_LOADING), "Error Loading gameActionInput: "),
        set(fld(this, f_ERROR_LOADING_ID), "Error Loading id: "),
        set(fld(this, f_ID), " id: "),
        set(fld(this, f_GAME_ACTION_INPUT), " GameActionInput: ")]).

    
jmethod('JcPersistanceStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPersistanceStrings', 'instance'))]).

