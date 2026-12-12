% Generated Code Do Not Modify

jclass('JcRemoteFramework', 'JObject', [], [], [], 'org.allbinary.input.automation', interface).

jmethod('JcRemoteFramework', s, jclinit, [],
    [nop]).

    
jmethod('JcRemoteFramework', i, jm_connect, [l_host],
    [abstract('JcRemoteFramework.connect')]).

    
jmethod('JcRemoteFramework', i, jm_disconnect, [l_bc],
    [abstract('JcRemoteFramework.disconnect')]).

    
jmethod('JcRemoteFramework', i, jm_getSystemProperties, [l_bc],
    [abstract('JcRemoteFramework.getSystemProperties')]).

