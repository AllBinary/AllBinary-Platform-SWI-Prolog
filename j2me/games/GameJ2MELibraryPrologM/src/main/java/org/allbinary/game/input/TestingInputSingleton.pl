% Generated Code Do Not Modify

jclass('JcTestingInputSingleton', 'JcAllBinaryGameLayer', ['JcGameInputInterface'], [f_inputProcessorArray = null, f_testInputPaintable = null], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcTestingInputSingleton', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryGameLayer', jclinit, [])),
        set(sf('JcTestingInputSingleton', 'instance'), new('JcTestingInputSingleton', []))]).

    
jmethod('JcTestingInputSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTestingInputSingleton', 'instance'))]).

    
jmethod('JcTestingInputSingleton', s, jnew, [],
    [ret(alloc('JcTestingInputSingleton', jinit_JcTestingInputSingleton, [], false))]).

jmethod('JcTestingInputSingleton', i, jinit_JcTestingInputSingleton, [],
    [nop,
        do(nv(this, 'JcAllBinaryGameLayer', jinit_JcAllBinaryGameLayer, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcRectangleFactory', 'SINGLETON'), scall('JcViewPosition', jm_getInstanceD, [])])),
        set(fld(this, f_inputProcessorArray), newarr([fld(scall('JcInputFactory', jm_getInstance, []), f_MAX)], null)),
        set(fld(this, f_testInputPaintable), scall('JcNullPaintable', jm_getInstance, [])),
        do(scall('JcGameInputProcessorUtil', jm_init, [fld(this, f_inputProcessorArray)]))]).

    
jmethod('JcTestingInputSingleton', i, jm_initInputProcessors, [],
    [nop]).

    
jmethod('JcTestingInputSingleton', i, jm_initInputProcessorsForTestInput, [l_aTestInputInterface],
    [nop,
        local(l_testInputInterface, l_aTestInputInterface),
        set(fld(this, f_testInputPaintable), l_testInputInterface),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'UP')), anon(1, 'JcAnon_org_allbinary_game_input_TestingInputSingleton_1', 'JcGameInputProcessor', [], [m(jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent], [nop,
                do(send(l_testInputInterface, jm_up, []))])], [])),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'DOWN')), anon(2, 'JcAnon_org_allbinary_game_input_TestingInputSingleton_2', 'JcGameInputProcessor', [], [m(jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent], [nop,
                do(send(l_testInputInterface, jm_down, []))])], [])),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'LEFT')), anon(3, 'JcAnon_org_allbinary_game_input_TestingInputSingleton_3', 'JcGameInputProcessor', [], [m(jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent], [nop,
                do(send(l_testInputInterface, jm_left, []))])], [])),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'RIGHT')), anon(4, 'JcAnon_org_allbinary_game_input_TestingInputSingleton_4', 'JcGameInputProcessor', [], [m(jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent], [nop,
                do(send(l_testInputInterface, jm_right, []))])], [])),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'KEY_NUM7')), anon(5, 'JcAnon_org_allbinary_game_input_TestingInputSingleton_5', 'JcGameInputProcessor', [], [m(jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent], [nop,
                do(send(l_testInputInterface, jm_strafeLeft, []))])], [])),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'KEY_NUM9')), anon(6, 'JcAnon_org_allbinary_game_input_TestingInputSingleton_6', 'JcGameInputProcessor', [], [m(jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent], [nop,
                do(send(l_testInputInterface, jm_strafeRight, []))])], [])),
        do(scall('JcGameInputProcessorUtil', jm_init, [fld(this, f_inputProcessorArray)]))]).

    
jmethod('JcTestingInputSingleton', i, jm_processInputList, [l_allbinaryLayerManager, l_list],
    [nop,
        local(l_key, 0),
        local(l_gameKeyEvent, null),
        local(l_size, send(l_list, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_gameKeyEvent, idx(fld(l_list, f_objectArray), l_index)),
            set(l_key, send(l_gameKeyEvent, jm_getKey, [])),
            do(send(idx(fld(this, f_inputProcessorArray), l_key), jm_processEvent, [l_allbinaryLayerManager, sf('JcGameKeyEvent', 'NONE')]))])]).

    
jmethod('JcTestingInputSingleton', i, jm_processInput, [l_allbinaryLayerManager],
    [nop,
        if(any([and(ne(l_allbinaryLayerManager, null), not(inst(l_allbinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcAllBinaryGameLayer', jm_processInput, [l_allbinaryLayerManager]))], []),
        do(send(this, jm_processInputList, [l_allbinaryLayerManager, send(this, jm_getGameKeyEventList, [])])),
        do(send(send(this, jm_getGameKeyEventList, []), jm_clear, []))]).

    
jmethod('JcTestingInputSingleton', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_testInputPaintable), jm_paint, [l_graphics]))]).

    
jmethod('JcTestingInputSingleton', i, jm_implmentsGameInputInterface, [],
    [nop,
        ret(true)]).

jclass('JcAnon_org_allbinary_game_input_TestingInputSingleton_1', 'JcGameInputProcessor', [], [jcap = []], [], 'org.allbinary.game.input', anonymous).

jclass('JcAnon_org_allbinary_game_input_TestingInputSingleton_2', 'JcGameInputProcessor', [], [jcap = []], [], 'org.allbinary.game.input', anonymous).

jclass('JcAnon_org_allbinary_game_input_TestingInputSingleton_3', 'JcGameInputProcessor', [], [jcap = []], [], 'org.allbinary.game.input', anonymous).

jclass('JcAnon_org_allbinary_game_input_TestingInputSingleton_4', 'JcGameInputProcessor', [], [jcap = []], [], 'org.allbinary.game.input', anonymous).

jclass('JcAnon_org_allbinary_game_input_TestingInputSingleton_5', 'JcGameInputProcessor', [], [jcap = []], [], 'org.allbinary.game.input', anonymous).

jclass('JcAnon_org_allbinary_game_input_TestingInputSingleton_6', 'JcGameInputProcessor', [], [jcap = []], [], 'org.allbinary.game.input', anonymous).

