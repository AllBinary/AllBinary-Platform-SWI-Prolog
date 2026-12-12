% Generated Code Do Not Modify

jclass('JcRemoteHighScoresProcessorFactory', 'JObject', [], [], ['SINGLETON' = null], 'org.allbinary.game.score.remote', class).

jmethod('JcRemoteHighScoresProcessorFactory', s, jclinit, [],
    [nop,
        set(sf('JcRemoteHighScoresProcessorFactory', 'SINGLETON'), new('JcRemoteHighScoresProcessor', []))]).

jmethod('JcRemoteHighScoresProcessorFactory', s, jnew, [],
    [ret(alloc('JcRemoteHighScoresProcessorFactory', jinit_JcRemoteHighScoresProcessorFactory, [], false))]).

jmethod('JcRemoteHighScoresProcessorFactory', i, jinit_JcRemoteHighScoresProcessorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRemoteHighScoresProcessorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRemoteHighScoresProcessorFactory', 'SINGLETON'))]).

