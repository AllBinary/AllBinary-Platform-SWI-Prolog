% Generated Code Do Not Modify

jclass('JcHighScoresFactoryInterface', 'JObject', [], [], [], 'org.allbinary.game.score', interface).

jmethod('JcHighScoresFactoryInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcHighScoresFactoryInterface', i, jm_fetchHighScores, [l_gameInfo, l_highScoresResultsListener],
    [abstract('JcHighScoresFactoryInterface.fetchHighScores')]).

    
jmethod('JcHighScoresFactoryInterface', i, jm_fetchHighScoresPreload, [l_gameInfo, l_highScoresResultsListener, l_preload],
    [abstract('JcHighScoresFactoryInterface.fetchHighScoresPreload')]).

    
jmethod('JcHighScoresFactoryInterface', i, jm_createHighScoresHelper, [],
    [abstract('JcHighScoresFactoryInterface.createHighScoresHelper')]).

