import pandas

data = pandas.read_csv("nato_phonetic_alphabet.csv")

phonetic_dict ={row.letter:row.code for (index, row) in data.iterrows()}
print(phonetic_dict)

def gen ():
    word = input("Enter a word please: ").upper()

    try:
        new_list = [phonetic_dict[letter] for letter in word]
    except KeyError:
        print("Sorry, just word from the alphabet please")
        gen()

    else:
        print(new_list)
gen()
