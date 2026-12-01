package body Actuador is

      procedure AbrirCompuerta (Id : in Reactor_Id) is
      begin
      delay 0.1;
         Reactores.Central(Id).SetCompuerta(True);
      end AbrirCompuerta;

      procedure CerrarCompuerta (Id : in Reactor_Id) is
      begin
      delay 0.1; 
         Reactores.Central(Id).SetCompuerta(False);
      end CerrarCompuerta;

      procedure BajarTemperatura (Id : in Reactor_Id; Temp : in Integer) is
      begin
         Reactores.Central(Id).BajarTemperatura(Temp);
      end BajarTemperatura;
   
end Actuador;
