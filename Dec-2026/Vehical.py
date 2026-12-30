class Vehical:
    def __init__(self, name, model, year):
        self.name = name
        self.model = model
        self.year = year

    def __repr__(self):
        return f"Vehical {self.name} and its {self.model} released in {self.year}"



