% Generated Code Do Not Modify

jclass('JcInGameOptionsForm', 'JcCommandForm', [], [], ['DISPLAY' = null, 'SAVE' = null, 'DEFAULT' = null], 'org.allbinary.game.configuration', class).

jmethod('JcInGameOptionsForm', s, jclinit, [],
    [nop,
        do(scall('JcCommandForm', jclinit, [])),
        set(sf('JcInGameOptionsForm', 'DISPLAY'), new('JcCommand', ["Options In Game", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(sf('JcInGameOptionsForm', 'SAVE'), new('JcCommand', ["Save", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(sf('JcInGameOptionsForm', 'DEFAULT'), new('JcCommand', ["Default", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1]))]).

    
jmethod('JcInGameOptionsForm', s, jnew, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcInGameOptionsForm', jinit_JcInGameOptionsForm, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcInGameOptionsForm', i, jinit_JcInGameOptionsForm, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcCommandForm', jinit_JcCommandForm, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        local(l_gameFeatureFormUtil, scall('JcGameFeatureFormUtil', jm_getInstance, [])),
        do(send(l_gameFeatureFormUtil, jm_addChoiceGroup, [this, send(scall('JcInGameFeatureChoiceGroups', jm_getExclusiveInstance, []), jm_get, []), sf('JcChoice', 'EXCLUSIVE')])),
        do(send(l_gameFeatureFormUtil, jm_addChoiceGroup, [this, send(scall('JcInGameFeatureChoiceGroups', jm_getMultipleInstance, []), jm_get, []), sf('JcChoice', 'MULTIPLE')])),
        do(send(this, jm_initCommands, [l_commandListener]))]).

    
jmethod('JcInGameOptionsForm', i, jm_initCommands, [l_cmdListener],
    [nop,
        do(send(this, jm_removeAllCommands, [])),
        do(send(this, jm_addCommand, [fld(scall('JcGameCommandsFactory', jm_getInstance, []), f_CLOSE_AND_SHOW_GAME_CANVAS)])),
        do(send(this, jm_addCommand, [sf('JcInGameOptionsForm', 'DEFAULT')])),
        do(send(this, jm_setCommandListener, [l_cmdListener]))]).

