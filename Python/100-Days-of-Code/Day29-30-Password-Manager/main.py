from tkinter import *
from tkinter import messagebox
from random  import randint, shuffle, choice
import pyperclip
import json

# ---------------------------- PASSWORD GENERATOR ------------------------------- #
#Password Generator Project
def Password_Reset_Inator():
    letters = ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z']
    numbers = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9']
    symbols = ['!', '#', '$', '%', '&', '(', ')', '*', '+']


    password_letters = [choice(letters) for _ in range(randint(7, 9))]
    password_symbols = [choice(symbols) for _ in range(randint(1, 4))]
    password_numbers = [choice(numbers) for _ in range(randint(1, 3))]

    password_list = password_letters + password_symbols + password_numbers
    shuffle(password_list)

    password = "".join(password_list)

    password_entry.delete(0, END)
    password_entry.insert(0,password)
    pyperclip.copy(password)

# ---------------------------- SAVE PASSWORD ------------------------------- #

def save():

    website = website_entry.get()
    email = email_entry.get()
    password = password_entry.get()
    new_data = {website:{
            "email": email,
            "password": password
    }}

    if len(website) == 0 or len(password) == 0:
        messagebox.showerror("Error", "Please enter all fields")

    else:
        try:
            with open("data.json","r") as data_f:
                    #Reading old data
                    data = json.load(data_f)
        except FileNotFoundError:
            with open("data.json","w") as data_f:
                json.dump(new_data, data_f, indent=4)
        else:
            #Updating old data with new
            data.update(new_data)

            with open("data.json","w") as data_f:
                #saving updated data
                json.dump(data, data_f, indent=4)
        finally:
            website_entry.delete(0, END)
            password_entry.delete(0, END)


# ---------------------------- FIND PASSWORD  ------------------------------- #
def find_psw():
    website = website_entry.get()
    try:
        with open("data.json") as data_f:
            dataF =json.load(data_f)
    except FileNotFoundError:
        messagebox.showinfo("Error", "No data found")
    else:
        if website in dataF:
            email = dataF[website]["email"]
            password = dataF[website]["password"]
            messagebox.showinfo(title = website, message = f"Email: {email}\n"
                                                                   f" Password: {password}")
        else:
            messagebox.showinfo("Error", f"No details found for {website}")



# ---------------------------- UI SETUP ------------------------------- #


window = Tk()
window.title("Password manager")
window.configure(padx=40, pady=40)

canvas = Canvas(width=200, height=200)
photo = PhotoImage(file = "logo.png")
canvas.create_image(100,100, image = photo)
canvas.grid(row=0, column=1)


#labels
website_label = Label(window, text = "Website: ", font=("Arial", 20), fg="black")
website_label.grid(row=1, column=0)

email_label = Label(window, text = "Email/Username: ", font=("Arial", 20), fg="black")
email_label.grid(row=2, column=0)

password_label = Label(window, text = "Password: ", font=("Arial", 20), fg="black")
password_label.grid(row=3, column=0)


#entries

website_entry = Entry(window,width = 21, font=("Arial", 20), fg="black")
website_entry.grid(row=1, column=1)
website_entry.focus()

email_entry = Entry(window,width = 35, font=("Arial", 20), fg="black")
email_entry.insert(0,"hello@gmail.com")
email_entry.grid(row=2, column=1,columnspan=2)

password_entry = Entry(window,width = 21, font=("Arial", 20), fg="black")
password_entry.grid(row=3, column=1)


#Button
generate_button = Button(text= "Generate Password", command = Password_Reset_Inator)
generate_button.grid(row=3, column=2)

add_button = Button(text= "Add", width= 44, command=save)
add_button.grid(row=4, column=1,columnspan=2)

search_button = Button(text= "Search", width = 13, command = find_psw)
search_button.grid(row=1, column=2)








window.mainloop()
