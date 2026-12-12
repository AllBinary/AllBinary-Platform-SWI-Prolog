% Generated Code Do Not Modify

jclass('JcSelectedRTSLayersPlayerUpgradeGameInputProcessor', 'JcSelectedRTSLayersPlayerGameInputProcessor', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcSelectedRTSLayersPlayerUpgradeGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSelectedRTSLayersPlayerGameInputProcessor', jclinit, []))]).

    
jmethod('JcSelectedRTSLayersPlayerUpgradeGameInputProcessor', s, jnew, [l_selectedRTSLayersPlayerGameInput],
    [ret(alloc('JcSelectedRTSLayersPlayerUpgradeGameInputProcessor', jinit_JcSelectedRTSLayersPlayerUpgradeGameInputProcessor, [l_selectedRTSLayersPlayerGameInput], false))]).

jmethod('JcSelectedRTSLayersPlayerUpgradeGameInputProcessor', i, jinit_JcSelectedRTSLayersPlayerUpgradeGameInputProcessor, [l_selectedRTSLayersPlayerGameInput],
    [nop,
        do(nv(this, 'JcSelectedRTSLayersPlayerGameInputProcessor', jinit_JcSelectedRTSLayersPlayerGameInputProcessor, [l_selectedRTSLayersPlayerGameInput]))]).

    
jmethod('JcSelectedRTSLayersPlayerUpgradeGameInputProcessor', i, jm_processEvent, [l_allbinaryLayerManager, l_gameKeyEvent],
    [nop,
        do(send(fld(this, f_selectedRTSLayersPlayerGameInput), jm_upgrade, []))]).

