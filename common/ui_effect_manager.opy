#!mainFile "../main.opy"

enum UeType :
    WORLDTEXT = 0
    EFFECT
    ICON

enum UeName:
    EFFECT1 = "光标特效"
    EFFECT2 = "检查点特效"
    WORLDTEXT1 = "检查点"
    

macro Player.addUE(name, ueType, ueId):
    self.addUE_i = len(self.ue_records)
    self.ue_records[self.addUE_i] = [name, ueType, ueId]

# removeUEByName的私有方法，禁止外部调用
macro Player.destroyUE(ueType):
    if ueType == UeType.WORLDTEXT:
        destroyInWorldText(self.ue_records[self.rUE_i][2])
    elif ueType == UeType.EFFECT:
        destroyEffect(self.ue_records[self.rUE_i][2])
    else:
        destroyIcon(self.ue_records[self.rUE_i][2])

macro Player.removeUEByName(name):
    for self.rUE_i in range(len(self.ue_records)):
        if self.ue_records[self.rUE_i][0] == name:
            self.destroyUE(self.ue_records[self.rUE_i][1])
            del self.ue_records[self.rUE_i]
            break

macro Player.removeAllUE():
    for self.rUE_i in range(len(self.ue_records)):
        self.destroyUE(self.ue_records[self.rUE_i][1])
    self.ue_records = []