#!mainFile "../main.opy"

rule "初始化镜头位置":
    @Event eachPlayer
    @Condition eventPlayer.maker_mode == true
    
    eventPlayer.camera_position = eventPlayer.getEyePosition()
    eventPlayer.startCamera(
        updateEveryFrame(eventPlayer.camera_position), 
        updateEveryFrame(eventPlayer.camera_position + eventPlayer.getFacingDirection() * 1000))


