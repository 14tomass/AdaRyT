with Reactores;
use Reactores;

package Actuador is

      procedure AbrirCompuerta (Id : in Reactor_Id);
      procedure CerrarCompuerta (Id : in Reactor_Id);
      procedure BajarTemperatura (Id : in Reactor_Id; Temp : in Integer);
   
end Actuador;