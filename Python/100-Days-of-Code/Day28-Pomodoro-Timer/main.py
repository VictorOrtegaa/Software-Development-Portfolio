from tkinter import *
import math
# ---------------------------- CONSTANTS ------------------------------- #
PINK = "#e2979c"
RED = "#e7305b"
GREEN = "#5D866C"
BEIGE = "#E6D8C3"
BROWN = "#4C4541"
FONT_NAME = "Courier"
WORK_MIN = 25
SHORT_BREAK_MIN = 5
LONG_BREAK_MIN = 20
reps = 0
timer = None

# ---------------------------- TIMER RESET ------------------------------- #


def reset_timer():
    window.after_cancel(timer)
    #timer text back to 00:00
    canvas.itemconfig(timer_text, text = "00:00")
    #title lable back to timer
    timer_label.config(text = "Timer")
    # reset checkmarks
    check_marks.config(text = "")
    global reps
    reps = 0


# ---------------------------- TIMER MECHANISM ------------------------------- # 

def start_timer():
    global reps
    reps += 1

    work_seconds = WORK_MIN * 60
    short_break_seconds = SHORT_BREAK_MIN * 60
    long_break_seconds = LONG_BREAK_MIN * 60


    if reps % 8 == 0:
        count_down(long_break_seconds)
        timer_label.config(text = "Timer", fg=RED, bg=BEIGE)
    elif reps % 2 == 0:
        count_down(short_break_seconds)
        timer_label.config(text = "Timer", fg=PINK, bg=BEIGE)
    else:
        count_down(work_seconds)
        timer_label.config(text = "Timer", fg=GREEN, bg=BEIGE)

# ---------------------------- COUNTDOWN MECHANISM ------------------------------- #

def count_down(count):


    count_min = math.floor(count / 60)
    count_sec = count % 60
    if count_sec < 10:
        count_sec = f"0{count_sec}"



    canvas.itemconfig(timer_text, text=f"{count_min}:{count_sec}")

    if count > 0:
        global timer
        timer = window.after(1000, count_down, count - 1)
    else:
        start_timer()
        marks = ""
        work_rep = math.floor(reps/2)
        for i in range(work_rep):
            marks += "✔"
        check_marks.config(text = marks)

# ---------------------------- UI SETUP ------------------------------- #
window = Tk()
window.title("Pomodoro")
window.configure(padx=100, pady=50, bg=BEIGE)


timer_label = Label(text = "Timer", font=(FONT_NAME,50), fg=GREEN, bg=BEIGE)
timer_label.grid(row = 0, column = 1)

canvas = Canvas(width=200, height = 224, bg=BEIGE, highlightthickness=0)
photo =PhotoImage(file = "tomato.png")
canvas.create_image(100,112,image = photo)
timer_text = canvas.create_text(100,130, text = "00:00", fill = BROWN, font=(FONT_NAME, 35, "bold"))
canvas.grid(column = 1, row = 1)



start_button = Button(text = "start", highlightthickness=0, command = start_timer)
start_button.grid(row = 3, column = 0)

reset_button = Button(text = "reset", highlightthickness=0, command = reset_timer)
reset_button.grid(row = 3, column = 3)

check_marks = Label(fg=GREEN, bg=BEIGE)
check_marks.grid(row = 4, column = 1)


window.mainloop()
