% Generated Code Do Not Modify

jclass('JcHighScoreCommands', 'JObject', [], [f_DISPLAY = null, f_PERSONAL = null, f_WORLD = null], ['instance' = null], 'org.allbinary.game.score', class).

jmethod('JcHighScoreCommands', s, jclinit, [],
    [nop,
        set(sf('JcHighScoreCommands', 'instance'), new('JcHighScoreCommands', []))]).

jmethod('JcHighScoreCommands', s, jnew, [],
    [ret(alloc('JcHighScoreCommands', jinit_JcHighScoreCommands, [], false))]).

jmethod('JcHighScoreCommands', i, jinit_JcHighScoreCommands, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_DISPLAY), new('JcCommand', ["Scores", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_PERSONAL), new('JcCommand', ["Personal", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(fld(this, f_WORLD), new('JcCommand', ["World", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1]))]).

    
jmethod('JcHighScoreCommands', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHighScoreCommands', 'instance'))]).

