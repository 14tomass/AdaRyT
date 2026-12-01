

package body Sensor is
      function LeerTemperatura (Id : in Reactor_Id) return Integer is
      begin
         delay 0.1;
         return Reactores.Central(Id).GetTemperatura;
      end LeerTemperatura;

      function LeerCompuerta (Id : in Reactor_Id) return Boolean is
      begin
         return Reactores.Central(Id).GetCompuerta;
      end LeerCompuerta;
   end Sensor;
