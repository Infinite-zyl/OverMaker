#!mainFile "../main.opy"

# 顺时针90度
macro Vector.clockwise = vect(-self.z, 0, self.x)

# 逆时针90度
macro Vector.counterclockwise = vect(self.z, 0, -self.x)

# 相反方向
macro Vector.backforward = vect(-self.x, 0, -self.z)