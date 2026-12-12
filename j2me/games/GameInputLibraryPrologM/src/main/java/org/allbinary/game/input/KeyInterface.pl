% Generated Code Do Not Modify

jclass('JcKeyInterface', 'JObject', [], [], [], 'org.allbinary.game.input', interface).

jmethod('JcKeyInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcKeyInterface', i, jm_keyPressed, [l_keyCode],
    [abstract('JcKeyInterface.keyPressed')]).

    
jmethod('JcKeyInterface', i, jm_keyReleased, [l_keyCode],
    [abstract('JcKeyInterface.keyReleased')]).

    
jmethod('JcKeyInterface', i, jm_keyPressedByDevice, [l_keyCode, l_deviceId],
    [abstract('JcKeyInterface.keyPressedByDevice')]).

    
jmethod('JcKeyInterface', i, jm_keyReleasedByDevice, [l_keyCode, l_deviceId],
    [abstract('JcKeyInterface.keyReleasedByDevice')]).

