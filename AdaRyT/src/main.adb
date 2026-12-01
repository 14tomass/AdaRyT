with Text_IO;
with Ada.Real_Time;
with Ada.Numerics.Discrete_Random;
with Reactores;
with Actuador;
with Sensor;
use Reactores;
use Actuador;
use Sensor;
use Ada.Real_Time;

procedure Main is


     
  task Generador_Calor;
   task body Generador_Calor is
   
      package Random_Reactor is new Ada.Numerics.Discrete_Random(Reactor_Id);
      Gen : Random_Reactor.Generator;
      Id : Reactor_Id;
      Siguiente : Time := Instante_Inicio;
      Periodo   : Time_Span := Seconds (2);
      
   begin
      Random_Reactor.Reset(Gen);
      loop
         Siguiente := Siguiente + Periodo;
         delay until Siguiente;
         Id := Random_Reactor.Random(Gen);
         Reactores.Central(Id).SubirTemperatura(150);
         Text_IO.Put_Line("Generador de calor: Reactor " & Integer'Image(Id) & " incrementa temperatura en 150");
         Text_IO.Put_Line("Temperatura actual del reactor " & Integer'Image(Id) & ": " & Integer'Image(Reactores.Central(Id).GetTemperatura));
      end loop;
   end Generador_Calor;

begin
   null;
end Main;