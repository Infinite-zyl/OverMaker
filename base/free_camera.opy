#!mainFile "../main.opy"

enum Speed:
    FAST = 0.3
    NORMAL = 0.1
    SLOW = 0.05
    TIME = 0.01

        
rule "前":
    @Event eachPlayer
    @Condition eventPlayer.maker_mode == true
    @Condition eventPlayer.getThrottle().z == 1
    
    if eventPlayer.isHoldingButton(Button.CROUCH):
        eventPlayer.camera_position += updateEveryFrame(updateEveryFrame(eventPlayer.getFacingDirection())) * Speed.SLOW
    elif eventPlayer.isHoldingButton(Button.ABILITY_1):
        eventPlayer.camera_position += updateEveryFrame(eventPlayer.getFacingDirection()) * Speed.FAST
    else:
        eventPlayer.camera_position += updateEveryFrame(eventPlayer.getFacingDirection()) * Speed.NORMAL
    wait(Speed.TIME)
    if ruleCondition:
        loop()


rule "后":
    @Event eachPlayer
    @Condition eventPlayer.maker_mode == true
    @Condition eventPlayer.getThrottle().z == -1
    
    if eventPlayer.isHoldingButton(Button.CROUCH):
        eventPlayer.camera_position += updateEveryFrame(eventPlayer.getFacingDirection()) * Speed.SLOW * -1
    elif eventPlayer.isHoldingButton(Button.ABILITY_1):
        eventPlayer.camera_position += updateEveryFrame(eventPlayer.getFacingDirection()) * Speed.FAST * -1
    else:
        eventPlayer.camera_position += updateEveryFrame(eventPlayer.getFacingDirection()) * Speed.NORMAL * -1
    wait(Speed.TIME)
    if ruleCondition:
        loop()

rule "左":
    @Event eachPlayer
    @Condition eventPlayer.maker_mode == true
    @Condition eventPlayer.getThrottle().x == 1
    
    if eventPlayer.isHoldingButton(Button.CROUCH):
        eventPlayer.camera_position += updateEveryFrame(eventPlayer.getFacingDirection()).counterclockwise * Speed.SLOW
    elif eventPlayer.isHoldingButton(Button.ABILITY_1):
        eventPlayer.camera_position += updateEveryFrame(eventPlayer.getFacingDirection()).counterclockwise * Speed.FAST
    else:
        eventPlayer.camera_position += updateEveryFrame(eventPlayer.getFacingDirection()).counterclockwise * Speed.NORMAL
    wait(Speed.TIME)
    if ruleCondition:
        loop()


rule "右":
    @Event eachPlayer
    @Condition eventPlayer.maker_mode == true
    @Condition eventPlayer.getThrottle().x == -1
    
    if eventPlayer.isHoldingButton(Button.CROUCH):
        eventPlayer.camera_position += updateEveryFrame(eventPlayer.getFacingDirection()).clockwise * Speed.SLOW
    elif eventPlayer.isHoldingButton(Button.ABILITY_1):
        eventPlayer.camera_position += updateEveryFrame(eventPlayer.getFacingDirection()).clockwise * Speed.FAST
    else:
        eventPlayer.camera_position += updateEveryFrame(eventPlayer.getFacingDirection()).clockwise * Speed.NORMAL
    wait(Speed.TIME)
    if ruleCondition:
        loop()

rule "上":
    @Event eachPlayer
    @Condition eventPlayer.maker_mode == true
    @Condition eventPlayer.isHoldingButton(Button.ABILITY_2) == true
    
    if eventPlayer.isHoldingButton(Button.CROUCH):
        eventPlayer.camera_position += Vector.UP * Speed.SLOW
    elif eventPlayer.isHoldingButton(Button.ABILITY_1):
        eventPlayer.camera_position += Vector.UP * Speed.FAST
    else:
        eventPlayer.camera_position += Vector.UP * Speed.NORMAL
    wait(Speed.TIME)
    if ruleCondition:
        loop()


rule "下":
    @Event eachPlayer
    @Condition eventPlayer.maker_mode == true
    @Condition eventPlayer.isHoldingButton(Button.ULTIMATE) == true
    
    
    if eventPlayer.isHoldingButton(Button.CROUCH):
        eventPlayer.camera_position += Vector.UP * Speed.SLOW * -1
    elif eventPlayer.isHoldingButton(Button.ABILITY_1):
        eventPlayer.camera_position += Vector.UP * Speed.FAST * -1
    else:
        eventPlayer.camera_position += Vector.UP * Speed.NORMAL * -1
    wait(Speed.TIME)
    if ruleCondition:
        loop()


rule "停止镜头":
    @Event eachPlayer
    @Condition eventPlayer.maker_mode == false
    
    eventPlayer.stopCamera()