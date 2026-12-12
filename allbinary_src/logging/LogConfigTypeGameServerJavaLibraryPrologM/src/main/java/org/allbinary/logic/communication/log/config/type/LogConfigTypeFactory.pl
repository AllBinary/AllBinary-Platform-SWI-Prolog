% Generated Code Do Not Modify

jclass('JcLogConfigTypeFactory', 'JObject', [], [f_NO_DESCRIPTION = null, f_INIT_SERVER = null, f_LOBBY_SERVER = null, f_GAME_SERVER = null, f_GAME_SIMULATOR = null, f_CUSTOM_TYPES = null], ['instance' = null], 'org.allbinary.logic.communication.log.config.type', class).

jmethod('JcLogConfigTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcLogConfigTypeFactory', 'instance'), new('JcLogConfigTypeFactory', []))]).

    
jmethod('JcLogConfigTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLogConfigTypeFactory', 'instance'))]).

    
jmethod('JcLogConfigTypeFactory', s, jnew, [],
    [ret(alloc('JcLogConfigTypeFactory', jinit_JcLogConfigTypeFactory, [], false))]).

jmethod('JcLogConfigTypeFactory', i, jinit_JcLogConfigTypeFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NO_DESCRIPTION), "No Description"),
        set(fld(this, f_INIT_SERVER), new('JcLogConfigType', ["Init Server", fld(this, f_NO_DESCRIPTION)])),
        set(fld(this, f_LOBBY_SERVER), new('JcLogConfigType', ["Lobby Server", fld(this, f_NO_DESCRIPTION)])),
        set(fld(this, f_GAME_SERVER), new('JcLogConfigType', ["Game Server", fld(this, f_NO_DESCRIPTION)])),
        set(fld(this, f_GAME_SIMULATOR), new('JcLogConfigType', ["Game Simulator", fld(this, f_NO_DESCRIPTION)])),
        set(fld(this, f_CUSTOM_TYPES), new('JcLogConfigType', ["Custom Types", fld(this, f_NO_DESCRIPTION)])),
        do(send(sf('JcLogConfigTypes', 'LOGGING'), jm_add, [fld(this, f_INIT_SERVER)]))]).

