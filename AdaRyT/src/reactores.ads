with Ada.Real_Time;
use Ada.Real_Time;

package Reactores is

   subtype Reactor_Id is Integer range 1..3;

   protected type Reactor is
      function GetTemperatura return Integer;
      function GetCompuerta return Boolean;
      procedure SubirTemperatura (Temp : in Integer);
      procedure BajarTemperatura (Temp : in Integer);
      procedure SetCompuerta (Estado : in Boolean);
   private
      Temperatura : Integer := 1450;
      Compuerta   : Boolean := False;
      
   end Reactor;


   type Reactores_Array is array (Reactor_Id) of Reactor;

   Central : Reactores_Array;
   Instante_Inicio: Time := Clock;

end Reactores;
