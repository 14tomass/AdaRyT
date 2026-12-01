package body Reactores is
   protected body Reactor is
      function GetTemperatura return Integer is
      begin
         return Temperatura;
      end GetTemperatura;

      function GetCompuerta return Boolean is
      begin
         return Compuerta;
      end GetCompuerta;

      procedure SubirTemperatura (Temp : in Integer) is
      begin
         Temperatura := Temperatura + Temp;
      end SubirTemperatura;

      procedure BajarTemperatura (Temp : in Integer) is
      begin
         Temperatura := Temperatura - Temp;
      end BajarTemperatura;

      procedure SetCompuerta (Estado : in Boolean) is
      begin
         Compuerta := Estado;
      end SetCompuerta;
   end Reactor;

end Reactores;
