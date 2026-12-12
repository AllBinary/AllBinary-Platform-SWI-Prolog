% Generated Code Do Not Modify

jclass('JcHealthInterface', 'JObject', [], [], [], 'org.allbinary.game.health', interface).

jmethod('JcHealthInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcHealthInterface', i, jm_isAlive, [],
    [abstract('JcHealthInterface.isAlive')]).

    
jmethod('JcHealthInterface', i, jm_damage, [l_ahealth],
    [abstract('JcHealthInterface.damage')]).

    
jmethod('JcHealthInterface', i, jm_heal, [l_ahealth],
    [abstract('JcHealthInterface.heal')]).

    
jmethod('JcHealthInterface', i, jm_healMax, [],
    [abstract('JcHealthInterface.healMax')]).

    
jmethod('JcHealthInterface', i, jm_getMaxHealth, [],
    [abstract('JcHealthInterface.getMaxHealth')]).

    
jmethod('JcHealthInterface', i, jm_setMaxHealth, [l_maxHealth],
    [abstract('JcHealthInterface.setMaxHealth')]).

    
jmethod('JcHealthInterface', i, jm_getHealth, [],
    [abstract('JcHealthInterface.getHealth')]).

    
jmethod('JcHealthInterface', i, jm_addListener, [l_healthListenerInterface],
    [abstract('JcHealthInterface.addListener')]).

