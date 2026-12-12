% Generated Code Do Not Modify

jclass('JcNoDragVelocityBehavior', 'JcVelocityBehaviorBase', [], [], ['instance' = null], 'org.allbinary.game.physics.velocity', class).

jmethod('JcNoDragVelocityBehavior', s, jclinit, [],
    [nop,
        do(scall('JcVelocityBehaviorBase', jclinit, [])),
        set(sf('JcNoDragVelocityBehavior', 'instance'), new('JcNoDragVelocityBehavior', []))]).

jmethod('JcNoDragVelocityBehavior', s, jnew, [],
    [ret(alloc('JcNoDragVelocityBehavior', jinit_JcNoDragVelocityBehavior, [], false))]).

jmethod('JcNoDragVelocityBehavior', i, jinit_JcNoDragVelocityBehavior, [],
    [do(nv(this, 'JcVelocityBehaviorBase', jinit_JcVelocityBehaviorBase, []))]).

