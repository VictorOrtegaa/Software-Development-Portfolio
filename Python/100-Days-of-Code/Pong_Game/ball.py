from turtle import Turtle

class Ball(Turtle):
    def __init__(self):
        super().__init__()
        self.color("white")
        self.shape("circle")
        self.penup()
        self.xmove = 10
        self.ymove = 10
        self.move_speed = 0.1

    def move(self):
        NewX = self.xcor() + self.xmove
        NewY = self.ycor() + self.ymove
        self.goto(NewX, NewY)


    def bounce_y(self):
        self.ymove *= -1

    def bounce_x(self):
        self.xmove *= -1
        self.move_speed *= 0.9

    def reset_ball(self):
        self.goto(0,0)
        self.move_speed = 0.1
        self.bounce_x()


