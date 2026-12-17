from tkinter import *

def mile_to_kilometer():
    miles = float(miles_input.get())

    if radio_state.get() == 1:
        result = miles * 5280
        km_result_label.config(text=f"{result}")
    elif radio_state.get() == 2:
        result = miles * 1.609
        km_result_label.config(text=f"{result}")
    else:
        result = miles * 1760
        km_result_label.config(text=f"{result}")


window = Tk()
window.title("Miles to Kilometers")
window.config(padx = 20, pady = 20)

miles_input = Entry(width=7)
miles_input.grid(column = 1, row= 0)

miles_label = Label(text = "Miles")
miles_label.grid(column = 2, row= 0)


is_equal_label = Label(text = "is equal to")
is_equal_label.grid(column = 0, row= 1)


km_result_label = Label(text = "0")
km_result_label.grid(column = 1, row= 1)

kilometer_label = Label(text = "Km")
kilometer_label.grid(column = 2, row= 1)

calculate_button = Button(text = "Calculate", command = mile_to_kilometer)
calculate_button.grid(column = 1, row= 2)

radio_state = IntVar()
radiobutton1 = Radiobutton(text="Feet", value=1, variable=radio_state)
radiobutton1.grid(column=0, row=3)

radiobutton2 = Radiobutton(text="Kilometers", value=2, variable=radio_state)
radiobutton2.grid(column=1, row=3)

radiobutton3 = Radiobutton(text="Yards", value=3, variable=radio_state)
radiobutton3.grid(column=2, row=3)




window.mainloop()
