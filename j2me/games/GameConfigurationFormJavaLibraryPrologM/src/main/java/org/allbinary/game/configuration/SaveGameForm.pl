% Generated Code Do Not Modify

jclass('JcSaveGameForm', 'JcCommandForm', [], [f_meUtil = null], ['FORM' = null], 'org.allbinary.game.configuration', class).

jmethod('JcSaveGameForm', s, jclinit, [],
    [nop,
        do(scall('JcCommandForm', jclinit, [])),
        set(sf('JcSaveGameForm', 'FORM'), scall('JcCommandForm', jm_getNullCommandForm, []))]).

    
jmethod('JcSaveGameForm', s, jm_createForm, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor],
    [nop,
        set(sf('JcSaveGameForm', 'FORM'), new('JcSaveGameForm', [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor])),
        ret(sf('JcSaveGameForm', 'FORM'))]).

    
jmethod('JcSaveGameForm', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSaveGameForm', 'FORM'))]).

    
jmethod('JcSaveGameForm', s, jnew, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcSaveGameForm', jinit_JcSaveGameForm, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcSaveGameForm', i, jinit_JcSaveGameForm, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcCommandForm', jinit_JcCommandForm, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_meUtil), scall('JcMIDPUtil', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        local(l_timeString, str(send(scall('JcABSystemWrapper', jm_getInstance, []), jm_currentTimeMillis, []))),
        do(send(fld(this, f_meUtil), jm_appendItem, [this, new('JcTextField', ["Name: ", l_timeString, 30, sf('JcTextField', 'ANY')])])),
        do(send(this, jm_initCommands, [l_commandListener]))]).

    
jmethod('JcSaveGameForm', i, jm_initCommands, [l_cmdListener],
    [nop,
        local(l_gameCommandsFactory, scall('JcGameCommandsFactory', jm_getInstance, [])),
        do(send(this, jm_removeAllCommands, [])),
        do(send(this, jm_addCommand, [fld(l_gameCommandsFactory, f_SAVE)])),
        do(send(this, jm_addCommand, [fld(l_gameCommandsFactory, f_CLOSE_AND_SHOW_GAME_CANVAS)])),
        do(send(this, jm_setCommandListener, [l_cmdListener]))]).

