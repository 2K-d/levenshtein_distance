with AUnit.Simple_Test_Cases; use AUnit.Simple_Test_Cases;
with AUnit.Assertions; use AUnit.Assertions;
with Levenshtein_Distance; use Levenshtein_Distance;
package body Suite is
   function Suite return Access_Test_Suite is
      Ret : constant Access_Test_Suite := new Test_Suite;
   begin
      Ret.Add_Test (Test_Case_Access'(new Test));
      return Ret;
   end Suite;

   overriding function Name (T : Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Test Levenshtein_Distance Package");
   end Name;

   overriding procedure Run_Test (T : in out Test) is
      pragma Unreferenced (T);
   begin
      Assert (Distance ("chien", "niche") = 4, "chien-niche KO");
      Assert (Distance ("", "hello") = 5, "-hello KO");
      Assert (Distance ("hello", "") = 5, "hello- KO");
      Assert (Distance ("", "") = 0, "- KO");
      Assert (Distance ("hello", "hello") = 0, "hello-hello KO");
      Assert (Distance ("L", "l") = 1, "L-l KO");
      Assert (abs (Ratio ("lewenstein", "levenshtein") - 0.9047) < 0.0001, "ratio KO");
   end Run_Test;
end Suite;
