from Vehical import Vehical


class TataTiago(Vehical):

    def __init__(self, name, model, year, brand):
        super().__init__(name, model, year)
        self.brand = brand


    def onRoadPrice(self):
        return 8.0