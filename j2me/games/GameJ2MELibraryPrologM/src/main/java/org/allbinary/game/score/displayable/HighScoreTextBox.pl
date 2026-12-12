% Generated Code Do Not Modify

jclass('JcHighScoreTextBox', 'JcCustomTextBox', [], [f_virtualKeyboardEventHandler = null, f_highScoreUtil = null, f_pleaseWait = null, f_paintable = null, f_submitted = false], [], 'org.allbinary.game.score.displayable', class).

jmethod('JcHighScoreTextBox', s, jclinit, [],
    [nop,
        do(scall('JcCustomTextBox', jclinit, []))]).

    
jmethod('JcHighScoreTextBox', s, jnew, [l_highScoresFactoryInterface, l_highScoresHelper, l_abeClientInformation, l_gameInfo, l_cmdListener, l_name, l_highScore, l_backgrounBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcHighScoreTextBox', jinit_JcHighScoreTextBox, [l_highScoresFactoryInterface, l_highScoresHelper, l_abeClientInformation, l_gameInfo, l_cmdListener, l_name, l_highScore, l_backgrounBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcHighScoreTextBox', i, jinit_JcHighScoreTextBox, [l_highScoresFactoryInterface, l_highScoresHelper, l_abeClientInformation, l_gameInfo, l_cmdListener, l_name, l_highScore, l_backgrounBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcCustomTextBox', jinit_JcCustomTextBox, [l_cmdListener, "New High Score Enter Name:", l_name, 12, sf('JcTextField', 'ANY'), scall('JcFont', jm_getDefaultFont, []), l_backgrounBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_virtualKeyboardEventHandler), scall('JcVirtualKeyboardEventHandler', jm_getInstance, [])),
        set(fld(this, f_pleaseWait), new('JcSimpleTextPaintable', [fld(fld(this, f_commonStrings), f_PLEASE_WAIT), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)])),
        set(fld(this, f_paintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_submitted), false),
        set(fld(this, f_highScoreUtil), new('JcHighScoreUtil', [l_highScoresFactoryInterface, l_highScoresHelper, l_abeClientInformation, l_gameInfo, l_cmdListener, l_name, l_highScore])),
        local(l_operatingSystemInterface, send(scall('JcOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, [])),
        if(send(l_operatingSystemInterface, jm_isOverScan, []), [
            local(l_username, send(scall('JcInApplicationPurchaseFactory', jm_getInstance, []), jm_getUserName, [])),
            do(send(send(this, jm_getTextFieldItem, []), jm_setString, [l_username]))], [])]).

    
jmethod('JcHighScoreTextBox', i, jm_initCommands, [l_cmdListener],
    [nop,
        do(send(this, jm_removeAllCommands, [])),
        do(send(scall('JcPostGameCommandFactory', jm_getInstance, []), jm_addCommands, [this])),
        do(send(this, jm_addCommand, [sf('JcHighScoreUtil', 'SUBMIT_TEXTBOX_COMMAND')])),
        do(send(this, jm_setCommandListener, [l_cmdListener]))]).

    
jmethod('JcHighScoreTextBox', i, jm_open, [],
    [nop,
        do(send(fld(this, f_virtualKeyboardEventHandler), jm_open, [])),
        set(fld(this, f_paintable), scall('JcNullPaintable', jm_getInstance, [])),
        do(sup(this, 'JcCustomTextBox', jm_open, []))]).

    
jmethod('JcHighScoreTextBox', i, jm_close, [],
    [nop,
        do(send(fld(this, f_virtualKeyboardEventHandler), jm_close, [])),
        set(fld(this, f_paintable), fld(this, f_pleaseWait)),
        do(send(fld(this, f_repaintBehavior), jm_onChangeRepaint, [this])),
        do(sup(this, 'JcCustomTextBox', jm_close, [])),
        do(send(this, jm_removeCommand, [sf('JcHighScoreUtil', 'SUBMIT_TEXTBOX_COMMAND')])),
        do(send(this, jm_update, [])),
        if(fld(this, f_submitted), [
            do(send(fld(this, f_highScoreUtil), jm_saveHighScore, []))], []),
        set(fld(this, f_paintable), scall('JcNullPaintable', jm_getInstance, [])),
        do(send(fld(this, f_repaintBehavior), jm_onChangeRepaint, [this]))]).

    
jmethod('JcHighScoreTextBox', i, jm_update, [],
    [nop,
        local(l_name, send(send(this, jm_getTextFieldItem, []), jm_getString, [])),
        do(send(fld(this, f_highScoreUtil), jm_update, [l_name])),
        do(sup(this, 'JcCustomTextBox', jm_update, []))]).

    
jmethod('JcHighScoreTextBox', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcCustomTextBox', jm_paint, [l_graphics]))], []),
        do(sup(this, 'JcCustomTextBox', jm_paint, [l_graphics])),
        do(send(fld(this, f_paintable), jm_paint, [l_graphics]))]).

    
jmethod('JcHighScoreTextBox', i, jm_saveHighScore, [],
    [nop,
        do(send(fld(this, f_highScoreUtil), jm_saveHighScore, []))]).

    
jmethod('JcHighScoreTextBox', i, jm_submit, [],
    [nop,
        do(send(fld(this, f_highScoreUtil), jm_submit, [this]))]).

