#!mainFile "../main.opy"

rule "创建光标":
    @Event eachPlayer
    @Condition eventPlayer.maker_mode == true

    createEffect(
        eventPlayer, 
        Effect.SPHERE, 
        eventPlayer.cursor_color, 
        raycast(
            updateEveryFrame(eventPlayer.camera_position), 
            updateEveryFrame(eventPlayer.camera_position + eventPlayer.getFacingDirection() * 1000), 
            null, 
            eventPlayer, 
            false).getHitPosition(), 
        0.5)
    eventPlayer.addUE(UeName.EFFECT1, UeType.EFFECT, getLastCreatedEntity())


rule "创建检查点效果":
    @Event eachPlayer
    @Condition eventPlayer.maker_mode
    @Condition eventPlayer.isHoldingButton(Button.PRIMARY_FIRE)
    @Condition eventPlayer.set_checkpoint_state

    
    eventPlayer.checkpoint_location = raycast(
            updateEveryFrame(eventPlayer.camera_position), 
            updateEveryFrame(eventPlayer.camera_position + eventPlayer.getFacingDirection() * 100), 
            null, 
            eventPlayer, 
            false).getHitPosition()

    createEffect(
        eventPlayer, 
        Effect.LIGHT_SHAFT, 
        Color.GREEN, 
        eventPlayer.checkpoint_location, 
            3, 
        EffectReeval.NONE)

    eventPlayer.checkpoint_name = "{}_{}".format(UeName.EFFECT2, eventPlayer.checkpoint_i)
    eventPlayer.addUE(eventPlayer.checkpoint_name, UeType.EFFECT, getLastCreatedEntity())
    eventPlayer.checkpoint_location_list[eventPlayer.checkpoint_i] = eventPlayer.checkpoint_location

    eventPlayer.checkpoint_worldname = "{}_{}".format(UeName.WORLDTEXT1, eventPlayer.checkpoint_i)
    createInWorldText(
        eventPlayer,
        eventPlayer.checkpoint_worldname, 
        eventPlayer.checkpoint_location + Vector.UP * 5, 
        1, 
        Clip.NONE, 
        WorldTextReeval.VISIBILITY)
    eventPlayer.addUE(eventPlayer.checkpoint_worldname, UeType.WORLDTEXT, getLastCreatedText())
    eventPlayer.checkpoint_i += 1
    
rule "相邻检查点校验":
    @Event eachPlayer
    @Condition eventPlayer.maker_mode == true
    @Condition eventPlayer.checkpoint_location_list != []

    eventPlayer.set_checkpoint_state = true
    if distance(
        raycast(
            updateEveryFrame(eventPlayer.camera_position), 
            updateEveryFrame(eventPlayer.camera_position + eventPlayer.getFacingDirection() * 100), 
            null, 
            eventPlayer, 
            false).getHitPosition(), 
        eventPlayer.checkpoint_location_list.last()) < 30:
            eventPlayer.set_checkpoint_state = false
    if eventPlayer.set_checkpoint_state:
        eventPlayer.cursor_color = Color.GREEN
    else:
        eventPlayer.cursor_color = Color.RED

    wait(0.1)
    if ruleCondition:
        loop()