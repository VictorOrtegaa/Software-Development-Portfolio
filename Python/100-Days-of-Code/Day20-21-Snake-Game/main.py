
from turtle import Screen
from food import Food
from scoreboard import Scoreboard
from snake import Snake

import time

screen = Screen()
screen.setup(width=600, height=600)
screen.bgcolor("black")
screen.tracer(0)
screen.title("El serpiente")

snake = Snake()
food = Food()
scoreboard = Scoreboard()

screen.listen()
screen.onkey(snake.up, "Up")
screen.onkey(snake.down, "Down")
screen.onkey(snake.left, "Left")
screen.onkey(snake.right, "Right")
screen.onkey(snake.up, "w")
screen.onkey(snake.down, "s")
screen.onkey(snake.left, "a")
screen.onkey(snake.right, "d")


game_on = True

def restart_game(x, y):
    global game_on

    if not game_on:
        snake.reset()
        food.reset()
        scoreboard.reset()
        game_on = True


screen.onclick(restart_game)


while True:
    while game_on:
        screen.update()
        time.sleep(0.1)
        snake.moving()

        # Detect collision FOOD
        if snake.head.distance(food) < 15:
            food.refresh()
            snake.extend_snake()
            scoreboard.increase_score()

        # Detect collision WALL
        if snake.head.xcor() > 280 or snake.head.xcor() < -280 or snake.head.ycor() > 280 or snake.head.ycor() < -280:
            game_on = False
            scoreboard.game_over()

        # Detect collision SNAKE
        for segment in snake.segments[1:]:
            if snake.head.distance(segment) < 10:
                game_on = False
                scoreboard.game_over()
                break

    screen.update()

screen.exitonclick()
