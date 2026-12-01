with Reactores;
use Reactores;

package Sensor is

      function LeerTemperatura (Id : in Reactor_Id) return Integer;
      function LeerCompuerta (Id : in Reactor_Id) return Boolean;
     
   end Sensor;
