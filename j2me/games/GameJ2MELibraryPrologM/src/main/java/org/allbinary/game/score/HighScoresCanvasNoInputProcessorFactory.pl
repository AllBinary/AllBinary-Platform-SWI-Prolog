% Generated Code Do Not Modify

jclass('JcHighScoresCanvasNoInputProcessorFactory', 'JObject', ['JcHighScoresCanvasInputProcessorFactoryInterface'], [], [], 'org.allbinary.game.score', class).

jmethod('JcHighScoresCanvasNoInputProcessorFactory', s, jclinit, [],
    [nop]).

jmethod('JcHighScoresCanvasNoInputProcessorFactory', s, jnew, [],
    [ret(alloc('JcHighScoresCanvasNoInputProcessorFactory', jinit_JcHighScoresCanvasNoInputProcessorFactory, [], false))]).

jmethod('JcHighScoresCanvasNoInputProcessorFactory', i, jinit_JcHighScoresCanvasNoInputProcessorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcHighScoresCanvasNoInputProcessorFactory', i, jm_getInstance, [l_highScoresCanvas],
    [nop,
        ret(new('JcHighScoresCanvasInputProcessor', [l_highScoresCanvas]))]).

