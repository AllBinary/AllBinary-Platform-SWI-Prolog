% Generated Code Do Not Modify

jclass('JcGenericConfigData', 'JObject', [], [], ['RELATIVE_PATH' = null, 'CONFIG_PATH' = null, 'MODULE_RELATIVE_PATH' = null, 'GAME_MODULE_RELATIVE_PATH' = null, 'MMO_GAME_MODULE_RELATIVE_PATH' = null, 'FREE_MMO_GAME_MODULE_RELATIVE_PATH' = null], 'org.allbinary.input.automation.module.generic', class).

jmethod('JcGenericConfigData', s, jclinit, [],
    [nop,
        set(sf('JcGenericConfigData', 'RELATIVE_PATH'), "./"),
        set(sf('JcGenericConfigData', 'CONFIG_PATH'), "modules/configs/"),
        set(sf('JcGenericConfigData', 'MODULE_RELATIVE_PATH'), cat(str(cat(str(sf('JcGenericConfigData', 'RELATIVE_PATH')), str(sf('JcGenericConfigData', 'CONFIG_PATH')))), str("allbinary/input/automation/module/"))),
        set(sf('JcGenericConfigData', 'GAME_MODULE_RELATIVE_PATH'), cat(str(sf('JcGenericConfigData', 'MODULE_RELATIVE_PATH')), str("game/"))),
        set(sf('JcGenericConfigData', 'MMO_GAME_MODULE_RELATIVE_PATH'), cat(str(sf('JcGenericConfigData', 'GAME_MODULE_RELATIVE_PATH')), str("mmog/"))),
        set(sf('JcGenericConfigData', 'FREE_MMO_GAME_MODULE_RELATIVE_PATH'), "free/")]).

    
jmethod('JcGenericConfigData', s, jnew, [],
    [ret(alloc('JcGenericConfigData', jinit_JcGenericConfigData, [], false))]).

jmethod('JcGenericConfigData', i, jinit_JcGenericConfigData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

