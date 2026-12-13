from random import choice
from turtle import Turtle
from random import randint
COLORS = ["red", "orange", "yellow", "green", "blue", "purple"]
STARTING_MOVE_DISTANCE = 5
MOVE_INCREMENT = 10


class CarManager:

    def __init__(self):
        self.allcars = []
        self.car_speed =  STARTING_MOVE_DISTANCE


    def create_car(self):
        new_car = Turtle()
        random_y = randint(-230, 230)
        new_car.shape("square")
        new_car.color(choice(COLORS))
        new_car.shapesize(stretch_wid=1, stretch_len=2)
        new_car.penup()
        new_car.goto(300, random_y)
        self.allcars.append(new_car)


    def move(self):
        for car in self.allcars:
            car.setheading(180)
            car.forward(self.car_speed)

    def increase_speed(self):
        self.car_speed += MOVE_INCREMENT






