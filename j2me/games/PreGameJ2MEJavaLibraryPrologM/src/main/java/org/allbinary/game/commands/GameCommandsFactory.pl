% Generated Code Do Not Modify

jclass('JcGameCommandsFactory', 'JObject', [], [f_TOGGLE_FULLSCREEN = null, f_TOGGLE_KEYBOARD = null, f_SET_MENU_DISPLAYABLE = null, f_APPLICATION_UPDATE = null, f_DISPLAY_ABOUT = null, f_OPEN_WEB_URL = null, f_CLOSE_OPTIONS = null, f_DISPLAY_OPTIONS = null, f_START_TRACE = null, f_STOP_TRACE = null, f_DEFAULT_OPTIONS = null, f_SHOW_GAME_CANVAS = null, f_CLOSE_AND_SHOW_GAME_CANVAS = null, f_QUIT_COMMAND = null, f_RESTART_COMMAND = null, f_DISPLAY_SAVE_FORM = null, f_SAVE = null, f_DISPLAY_LOAD_FORM = null, f_LOAD_FILE = null, f_DELETE_FILE = null, f_EXIT_COMMAND = null, f_EXIT_WITHOUT_PROGRESS_COMMAND = null, f_START_COMMAND = null, f_CONTINUE_COMMAND = null, f_SELECT_COMMAND = null, f_FEATURE_UPDATE = null, f_BUY_COMMAND = null], ['instance' = null], 'org.allbinary.game.commands', class).

jmethod('JcGameCommandsFactory', s, jclinit, [],
    [nop,
        set(sf('JcGameCommandsFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcGameCommandsFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcGameCommandsFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcGameCommandsFactory', 'instance'), new('JcGameCommandsFactory', []))], []),
        ret(sf('JcGameCommandsFactory', 'instance'))]).

    
jmethod('JcGameCommandsFactory', s, jnew, [],
    [ret(alloc('JcGameCommandsFactory', jinit_JcGameCommandsFactory, [], false))]).

jmethod('JcGameCommandsFactory', i, jinit_JcGameCommandsFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_TOGGLE_FULLSCREEN), new('JcCommand', ["Toggle FullScreen", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_TOGGLE_KEYBOARD), new('JcCommand', ["Keyboard", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_SET_MENU_DISPLAYABLE), new('JcCommand', ["Set Menu Displayable", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_APPLICATION_UPDATE), new('JcCommand', [fld(scall('JcCommonStrings', jm_getInstance, []), f_UPDATE), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_DISPLAY_ABOUT), new('JcCommand', [fld(scall('JcCanvasStrings', jm_getInstance, []), f_ABOUT), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 2])),
        set(fld(this, f_OPEN_WEB_URL), new('JcCommand', ["Open Web URL", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 2])),
        set(fld(this, f_CLOSE_OPTIONS), new('JcCommand', ["Back", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_DISPLAY_OPTIONS), new('JcCommand', [fld(scall('JcCanvasStrings', jm_getInstance, []), f_OPTIONS), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 2])),
        set(fld(this, f_START_TRACE), new('JcCommand', ["Start Trace", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_STOP_TRACE), new('JcCommand', ["Stop Trace", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_DEFAULT_OPTIONS), new('JcCommand', ["Default", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_SHOW_GAME_CANVAS), new('JcCommand', ["Back to Game", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_CLOSE_AND_SHOW_GAME_CANVAS), new('JcCommand', ["Back", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_QUIT_COMMAND), new('JcCommand', ["Quit", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'STOP'), 1])),
        set(fld(this, f_RESTART_COMMAND), new('JcCommand', ["Restart", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 0])),
        set(fld(this, f_DISPLAY_SAVE_FORM), new('JcCommand', ["Save To", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 3])),
        set(fld(this, f_SAVE), new('JcCommand', ["Save", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 3])),
        set(fld(this, f_DISPLAY_LOAD_FORM), new('JcCommand', ["Load", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 3])),
        set(fld(this, f_LOAD_FILE), new('JcCommand', ["Load File", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 3])),
        set(fld(this, f_DELETE_FILE), new('JcCommand', ["Delete File", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_EXIT_COMMAND), new('JcCommand', ["Exit", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'EXIT'), 2])),
        set(fld(this, f_EXIT_WITHOUT_PROGRESS_COMMAND), new('JcCommand', ["Exit Without Progress", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'EXIT'), 2])),
        set(fld(this, f_START_COMMAND), new('JcCommand', [fld(scall('JcCommonStrings', jm_getInstance, []), f_START), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_CONTINUE_COMMAND), new('JcCommand', ["Continue", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_SELECT_COMMAND), new('JcCommand', ["Select", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_FEATURE_UPDATE), new('JcCommand', ["Feature Update", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_BUY_COMMAND), new('JcCommand', ["BUY", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1]))]).

