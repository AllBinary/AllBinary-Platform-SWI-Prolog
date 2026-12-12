% Generated Code Do Not Modify

jclass('JcHighScoresCanvasChangeLevelInputProcessorFactory', 'JObject', ['JcHighScoresCanvasInputProcessorFactoryInterface'], [], [], 'org.allbinary.game.score', class).

jmethod('JcHighScoresCanvasChangeLevelInputProcessorFactory', s, jclinit, [],
    [nop]).

jmethod('JcHighScoresCanvasChangeLevelInputProcessorFactory', s, jnew, [],
    [ret(alloc('JcHighScoresCanvasChangeLevelInputProcessorFactory', jinit_JcHighScoresCanvasChangeLevelInputProcessorFactory, [], false))]).

jmethod('JcHighScoresCanvasChangeLevelInputProcessorFactory', i, jinit_JcHighScoresCanvasChangeLevelInputProcessorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcHighScoresCanvasChangeLevelInputProcessorFactory', i, jm_getInstance, [l_highScoresCanvas],
    [nop,
        ret(new('JcHighScoresCanvasLevelChangeInputProcessor', [l_highScoresCanvas]))]).

