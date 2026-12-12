% Generated Code Do Not Modify

jclass('JcHighScoresInterface', 'JObject', [], [], [], 'org.allbinary.game.score', interface).

jmethod('JcHighScoresInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcHighScoresInterface', i, jm_getList, [],
    [abstract('JcHighScoresInterface.getList')]).

    
jmethod('JcHighScoresInterface', i, jm_addHighScore, [l_newHighScore],
    [abstract('JcHighScoresInterface.addHighScore')]).

    
jmethod('JcHighScoresInterface', i, jm_getTotal, [],
    [abstract('JcHighScoresInterface.getTotal')]).

    
jmethod('JcHighScoresInterface', i, jm_isBestScore, [l_newHighScore],
    [abstract('JcHighScoresInterface.isBestScore')]).

