% Generated Code Do Not Modify

jclass('JcMovementInterface', 'JObject', [], [], [], 'org.allbinary.physics.movement', interface).

jmethod('JcMovementInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcMovementInterface', i, jm_init, [l_speedBasicDecimal, l_angle, l_otherAngle],
    [abstract('JcMovementInterface.init')]).

    
jmethod('JcMovementInterface', i, jm_process, [l_layer],
    [abstract('JcMovementInterface.process')]).

    
jmethod('JcMovementInterface', i, jm_stop, [],
    [abstract('JcMovementInterface.stop')]).

