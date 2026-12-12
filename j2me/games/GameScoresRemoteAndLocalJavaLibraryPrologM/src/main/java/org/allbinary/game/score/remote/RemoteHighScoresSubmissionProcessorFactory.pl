% Generated Code Do Not Modify

jclass('JcRemoteHighScoresSubmissionProcessorFactory', 'JObject', [], [], ['SINGLETON' = null], 'org.allbinary.game.score.remote', class).

jmethod('JcRemoteHighScoresSubmissionProcessorFactory', s, jclinit, [],
    [nop,
        set(sf('JcRemoteHighScoresSubmissionProcessorFactory', 'SINGLETON'), new('JcRemoteHighScoresSubmissionProcessor', []))]).

jmethod('JcRemoteHighScoresSubmissionProcessorFactory', s, jnew, [],
    [ret(alloc('JcRemoteHighScoresSubmissionProcessorFactory', jinit_JcRemoteHighScoresSubmissionProcessorFactory, [], false))]).

jmethod('JcRemoteHighScoresSubmissionProcessorFactory', i, jinit_JcRemoteHighScoresSubmissionProcessorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRemoteHighScoresSubmissionProcessorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRemoteHighScoresSubmissionProcessorFactory', 'SINGLETON'))]).

