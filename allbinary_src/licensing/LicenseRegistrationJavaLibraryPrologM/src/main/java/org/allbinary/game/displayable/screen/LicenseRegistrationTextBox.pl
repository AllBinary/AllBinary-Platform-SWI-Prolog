% Generated Code Do Not Modify

jclass('JcLicenseRegistrationTextBox', 'JcCustomTextBox', [], [f_logUtil_LicenseRegistrationTextBox = null, f_pleaseWaitPaintable = null, f_paintable = null], ['DISPLAY_COMMAND' = null, 'SUBMIT_COMMAND' = null], 'org.allbinary.game.displayable.screen', class).

jmethod('JcLicenseRegistrationTextBox', s, jclinit, [],
    [nop,
        do(scall('JcCustomTextBox', jclinit, [])),
        set(sf('JcLicenseRegistrationTextBox', 'DISPLAY_COMMAND'), new('JcCommand', ["Register", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 3])),
        set(sf('JcLicenseRegistrationTextBox', 'SUBMIT_COMMAND'), new('JcCommand', ["Submit", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 3]))]).

    
jmethod('JcLicenseRegistrationTextBox', s, jnew, [l_cmdListener, l_backgrounBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcLicenseRegistrationTextBox', jinit_JcLicenseRegistrationTextBox, [l_cmdListener, l_backgrounBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcLicenseRegistrationTextBox', i, jinit_JcLicenseRegistrationTextBox, [l_cmdListener, l_backgrounBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcCustomTextBox', jinit_JcCustomTextBox, [l_cmdListener, "Enter Registration Code:", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), 60, sf('JcTextField', 'ANY'), scall('JcFont', jm_getDefaultFont, []), l_backgrounBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_logUtil_LicenseRegistrationTextBox), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_pleaseWaitPaintable), new('JcSimpleTextPaintable', [fld(fld(this, f_commonStrings), f_PLEASE_WAIT), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)])),
        set(fld(this, f_paintable), scall('JcNullPaintable', jm_getInstance, []))]).

    
jmethod('JcLicenseRegistrationTextBox', i, jm_initCommands, [l_cmdListener],
    [nop,
        do(send(this, jm_removeAllCommands, [])),
        do(send(this, jm_addCommand, [fld(scall('JcGameCommandsFactory', jm_getInstance, []), f_CLOSE_AND_SHOW_GAME_CANVAS)])),
        do(send(this, jm_addCommand, [fld(scall('JcGameCommandsFactory', jm_getInstance, []), f_TOGGLE_KEYBOARD)])),
        do(send(this, jm_addCommand, [sf('JcLicenseRegistrationTextBox', 'SUBMIT_COMMAND')])),
        do(send(this, jm_setCommandListener, [l_cmdListener]))]).

    
jmethod('JcLicenseRegistrationTextBox', i, jm_open, [],
    [nop,
        try([
            local(l_virtualKeyboardEventHandler, scall('JcVirtualKeyboardEventHandler', jm_getInstance, [])),
            do(send(l_virtualKeyboardEventHandler, jm_fireEvent, [fld(l_virtualKeyboardEventHandler, f_SHOW_EVENT)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_LicenseRegistrationTextBox), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "open", l_e]))])], none),
        do(sup(this, 'JcCustomTextBox', jm_open, [])),
        set(fld(this, f_paintable), scall('JcNullPaintable', jm_getInstance, [])),
        do(send(this, jm_repaint, []))]).

    
jmethod('JcLicenseRegistrationTextBox', i, jm_close, [],
    [nop,
        try([
            local(l_virtualKeyboardEventHandler, scall('JcVirtualKeyboardEventHandler', jm_getInstance, [])),
            do(send(l_virtualKeyboardEventHandler, jm_fireEvent, [fld(l_virtualKeyboardEventHandler, f_HIDE_EVENT)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_LicenseRegistrationTextBox), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "open", l_e]))])], none),
        set(fld(this, f_paintable), fld(this, f_pleaseWaitPaintable)),
        do(send(this, jm_repaint, [])),
        do(sup(this, 'JcCustomTextBox', jm_close, []))]).

    
jmethod('JcLicenseRegistrationTextBox', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcCustomTextBox', jm_paint, [l_graphics]))], []),
        do(sup(this, 'JcCustomTextBox', jm_paint, [l_graphics])),
        do(send(fld(this, f_paintable), jm_paint, [l_graphics]))]).

    
jmethod('JcLicenseRegistrationTextBox', i, jm_submit, [],
    [nop,
        local(l_commandListener, send(this, jm_getCustomCommandListener, [])),
        do(send(l_commandListener, jm_commandAction, [sf('JcLicenseRegistrationTextBox', 'SUBMIT_COMMAND'), this]))]).

