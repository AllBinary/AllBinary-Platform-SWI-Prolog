% Generated Code Do Not Modify

jclass('JcHighScoreCommandsFactory', 'JcHighScoreCommandsBaseFactory', [], [], ['instance' = null], 'org.allbinary.game.score', class).

jmethod('JcHighScoreCommandsFactory', s, jclinit, [],
    [nop,
        do(scall('JcHighScoreCommandsBaseFactory', jclinit, [])),
        set(sf('JcHighScoreCommandsFactory', 'instance'), new('JcHighScoreCommandsFactory', []))]).

    
jmethod('JcHighScoreCommandsFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHighScoreCommandsFactory', 'instance'))]).

    
jmethod('JcHighScoreCommandsFactory', s, jnew, [],
    [ret(alloc('JcHighScoreCommandsFactory', jinit_JcHighScoreCommandsFactory, [], false))]).

jmethod('JcHighScoreCommandsFactory', i, jinit_JcHighScoreCommandsFactory, [],
    [nop,
        do(nv(this, 'JcHighScoreCommandsBaseFactory', jinit_JcHighScoreCommandsBaseFactory, [arr([fld(scall('JcHighScoreCommands', jm_getInstance, []), f_PERSONAL), fld(scall('JcHighScoreCommands', jm_getInstance, []), f_WORLD)])]))]).

